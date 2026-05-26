<%@ Page Language="C#" %>

<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="System.Web.Script.Serialization" %>

<script runat="server">

protected void Page_Load(object sender, EventArgs e)
{
    string folder = @"C:\report2\reports";

    var files = Directory.GetFiles(folder);

    var list = new System.Collections.Generic.List<object>();

    foreach (string file in files)
    {
        FileInfo info = new FileInfo(file);

        list.Add(new
        {
            name = info.Name,
            modified = info.LastWriteTime.ToString("dd-MM-yyyy HH:mm:ss"),
            type = info.Extension.Replace(".", "").ToUpper(),
            size = (info.Length / 1024.0).ToString("0.00") + " KB"
        });
    }

    JavaScriptSerializer js = new JavaScriptSerializer();

    Response.ContentType = "application/json";

    Response.Write(js.Serialize(list));
}

</script>