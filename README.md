After a long time of using [Awesome-CV](https://github.com/posquit0/Awesome-CV) and not really understanding it well enough to make the
modifications I wanted and odd side effects happening when I did make changes I wrote this CV from scratch in latex. I've since
moved it to [Typst](https://typst.app).

This should be fairly easy to use for your own CV by copying example.typ to cv.typ and filling in the details, and template.typ
should be simple enough to make any required changes you need.

I've included a Dockerfile that will download the template and create the PDF for you:

```
docker build --build-arg CV_FILE=cv.typ -o . .
```
