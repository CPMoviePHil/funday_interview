import 'package:flutter/material.dart';

import '../../utils/format_util.dart';

class AudioPlayerItemUI extends StatelessWidget {

  final String title;
  final String? url;
  final String? path;
  final String? datetime;

  const AudioPlayerItemUI({super.key, required this.title, this.url, this.path, this.datetime});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 25, horizontal: 20),
      decoration: BoxDecoration(
        border: BoxBorder.fromLTRB(
          bottom: BorderSide(width: 1),
        ),
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 20),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 3),
                decoration: BoxDecoration(
                  border: Border.all(width: 0.8),
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                child: path != null ? Row(
                  children: <Widget>[
                    Icon(
                      Icons.play_arrow_sharp,
                    ),
                    Text("播放"),
                  ],
                ) : Row(
                  children: [
                    Icon(
                      Icons.file_download_outlined,
                    ),
                    Text("下載")
                  ],
                ),
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              if (datetime != null)
                Text(timeFormatter.format(DateTime.parse(datetime!))),
            ],
          )
        ],
      ),
    );
  }
}