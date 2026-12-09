import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'core/container.dart';
import 'core/privacy.dart';
import 'core/quality.dart';

void main()=>runApp(const OneCleanApp());
class OneCleanApp extends StatelessWidget {
  const OneCleanApp({super.key});
  @override
  Widget build(BuildContext context)=>MaterialApp(
    title:'oneCleanIA',debugShowCheckedModeBanner:false,
    theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xff087f73),brightness:Brightness.dark),useMaterial3:true),
    home:const Home(),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override State<Home> createState()=>_HomeState();
}
class _HomeState extends State<Home> {
  Uint8List? original, output;
  Inspection? info;
  Fingerprint? originalFingerprint;
  String message='Selecciona una fotografía propia o autorizada.';
  bool busy=false;
  Future<void> run(Future<void> Function() action) async {
    if(busy)return;
    setState(()=>busy=true);
    try { await action(); }
    catch(e) { if(mounted) setState(()=>message=e.toString()); }
    finally { if(mounted)setState(()=>busy=false); }
  }
  Future<void> pick()=>run(()async{
    final r=await FilePicker.platform.pickFiles(type:FileType.custom,allowedExtensions:['jpg','jpeg','png','webp'],withData:false);
    if(r==null || !mounted)return;
    setState((){original=null;output=null;info=null;originalFingerprint=null;message='Analizando...';});
    final file=r.files.single;
    if(file.size>maxFileBytes) throw StateError('Máximo 24 MiB.');
    final bytes=await file.xFile.readAsBytes();
    final i=await compute(inspect,bytes);
    final f=await fingerprint(bytes);
    if(!mounted)return;
    setState((){original=bytes;info=i;originalFingerprint=f;message='Imagen analizada. El archivo original permanece intacto.';});
  });
  Future<void> process()=>run(()async{
    final bytes=original, before=originalFingerprint;
    if(bytes==null || before==null)return;
    setState((){output=null;message='Verificando fidelidad...';});
    final r=await compute(removePrivateExif,bytes);
    final after=await fingerprint(r.bytes);
    if(!before.same(after))throw StateError('Resultado rechazado: cambió la imagen decodificada.');
    if(!mounted)return;
    setState((){output=r.bytes;message=r.removed==0?'No se encontró EXIF compatible; copia idéntica.':'EXIF retirado. Resolución y píxeles decodificados idénticos. Sin recomprimir.';});
  });
  Future<void> save()=>run(()async{
    final bytes=output,i=info;
    if(bytes==null||i==null)return;
    final location=await FilePicker.platform.saveFile(dialogTitle:'Guardar una copia',fileName:'oneCleanIA-${DateTime.now().millisecondsSinceEpoch}.${i.extension}',bytes:bytes);
    if(!mounted)return;
    setState(()=>message=location==null?'Guardado cancelado.':'Copia exportada.');
  });
  @override Widget build(BuildContext context) {
    final i=info,f=originalFingerprint;
    return Scaffold(
      appBar:AppBar(title:const Text('oneCleanIA')),
      body:SafeArea(child:ListView(padding:const EdgeInsets.all(20),children:[
        Text('Máxima fidelidad',style:Theme.of(context).textTheme.headlineMedium),
        const Text('Procesamiento local · Original intacto'),
        const SizedBox(height:20),
        FilledButton.icon(onPressed:busy?null:pick,icon:const Icon(Icons.add_photo_alternate_outlined),label:const Text('Seleccionar fotografía')),
        if(busy)const LinearProgressIndicator(),
        if(original!=null)...[
          const SizedBox(height:16),
          Row(children:[
            Expanded(child:Column(children:[const Text('Original'),Image.memory(original!,cacheWidth:480,height:160,fit:BoxFit.contain)])),
            const SizedBox(width:8),
            Expanded(child:Column(children:[const Text('Resultado'),if(output!=null)Image.memory(output!,cacheWidth:480,height:160,fit:BoxFit.contain)else const SizedBox(height:160,child:Center(child:Icon(Icons.image_outlined,size:36)))]))
          ]),
          Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Text('${i!.kind.name.toUpperCase()} · ${f!.width} × ${f.height} px'),
            Text('EXIF: ${i.exifCount} segmento(s)'),
            Text(i.credentialsPossible?'C2PA / APP11: posible credencial; archivo protegido.':'C2PA: sin contenedor reconocido (no es una verificación criptográfica).'),
            const Text('SynthID: no verificado.'),
            if(i.complex)const Text('Estructura especial: edición bloqueada para evitar pérdida de información.'),
          ]))),
          FilledButton(onPressed:busy||i.credentialsPossible||i.complex?null:process,child:const Text('Retirar EXIF compatible')),
          OutlinedButton.icon(onPressed:busy||output==null?null:save,icon:const Icon(Icons.save_alt),label:const Text('Guardar copia')),
        ],
        const SizedBox(height:16),
        Semantics(liveRegion:true,child:Text(message)),
        const SizedBox(height:24),
        const Text('Piloto 0.1 · No certifica autenticidad ni elimina SynthID. Las credenciales de procedencia se conservan.'),
      ])),
    );
  }
}
