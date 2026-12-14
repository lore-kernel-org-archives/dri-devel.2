Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2AB606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 02:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=microsoft.com header.i=microsoft-noreply@microsoft.com header.a=rsa-sha256 header.s=s1024-meo header.b=U5oBSDkM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61E4B10EBB0;
	Mon, 14 Dec 2026 02:06:59 +0000 (UTC)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11021095.outbound.protection.outlook.com [52.101.65.95])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8C4E10EBB0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 02:06:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gsq46nuqMgz7aUdz9fcBm6d9BY1bNUlRPwHBoUD6mEIoHqwyIeQ9kCWMWIPRWiq4vR0BReJjhYe7AEfWhD8HqJFtZW65PmdXBGswZe4OFlcQD8KRWOP30Ec+usHKtRdGyrGPDSziS+JAwYHrWNdcoxsSYiGO9NTF5aQjeScmGqbYmjKLs1OsoCQ0pnvYZYHDF6sYgi49uNnL8iDCFhQ56+2/SjeozyHjk2TgWJI741JaWhE8iqwKMLPYKYcz/xkXdl6yQbgFTy+adCrlFRYM7DuionvpNCX4tE8EtfbybneWPlVmAdqKHfqfOynZTgteUrDmFNGBwgQvRAl15pZ/gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oaxPCzdkjWXWX1BCDZTDJho4URyku5SiUp9PWiRHSMI=;
 b=P24Z9Yw4oiabCIIXuHlwpcprIQwmIB7IPP2FIdvhmYmdVmYLdYZc8JzJhP7jRt12iejhLdvjfD5sEhwT4VLqbV1kW/Fx6Delm9cY3nCLYMecskHyRWWm8vTWRlhIz67flTJDXRdJq7A7G3VFHHs/2cerN0s1N7ftx1M509HunZMgODm5tVFieaoUjKhad12kGdjhDg1m+HFNjOUAUoubNc0PUQPGuvKDpQfN9m40LjaLYjVliuOO8VOMVY73x1jplih8Kg/JMxTcnQDvW+twAzMu32ogZXQa4QuPJDCasf83OvgCBkaUbxwqiLeTV7dODkbccFQ85GXRn3tTwYuM5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
Received: from outlook.office365.com (2603:10a6:800:36e::11) by
 VI0P189MB3189.EURP189.PROD.OUTLOOK.COM with HTTP via
 VIXP296CA0038.AUTP296.PROD.OUTLOOK.COM; Mon, 14 Dec 2026 02:06:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=microsoft.com; s=s1024-meo;
 c=relaxed/relaxed; i=microsoft-noreply@microsoft.com; t=1797214010;
 h=from:subject:date:message-id:to:mime-version:content-type;
 bh=oaxPCzdkjWXWX1BCDZTDJho4URyku5SiUp9PWiRHSMI=;
 b=U5oBSDkMZGJkauy4AXfAvc0vsYmf+wzVV3xz20bbo1HO9t3AcMijJgr/5m4a5PRyWVUjgxVLrUQ
 JxlVEnJxb2mAX0Ho5lx3HhuK2cJmkpfe/AWYF2HKwC+fSWICQ4Gl5uyFtwDaRZyK1LbnEGVJJhnFd
 35sF5PqPKXGnnkm/Qh8=
From: Microsoft <microsoft-noreply@microsoft.com>
Date: Mon, 14 Dec 2026 02:06:50 +0000
Subject: Finish creating your account
Message-Id: <eur-cu02_9e240018-fde7-461e-b93d-ecdc1c7e843e@meo-prod.az.westeurope.microsoft.com>
To: dri-devel@lists.freedesktop.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="=-vD6oqRZrPslJJDn7TzP7lA=="
X-MS-PublicTrafficType: Email
client-request-id: ec378638-02d9-41aa-8e0a-300f0c74bb4f
request-id: 91d73012-e8f0-c3a7-780f-e3be1ed6e4c5
X-MS-TrafficTypeDiagnostic: VI0P189MB3189:EE_MeoEmail
X-MS-Exchange-SenderADCheck: 0
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|61400799027|376014|586017|34036016|7049299003|3109299003|69100299015|7149299003|7146999003|10067099003|6143699003|13003099007|5143699018|19003699004|261028144727099003|261019132127099003|261026140227099003|261022105027099003|261022113327099003|261019143827099003|261019150727099003|261019141927099003|261026121527099003|261009223027099003|8096899003|4076899003|56012099006|16102099003|18002099003;
X-Microsoft-Antispam-Message-Info: AlripKAVFfwtqSii5j6fQksl68iyN9HwyQAKLFubD/3jOTTv0Lk46nWsEqTTEaFxAJ4PZMvyO6CNDR4NDFe58bGRs2gVbDOSVNQZPtQPzUhwAA9YToOQ86K1jG47JtivlWi+w+oke+C3BEMERUFVFcHcOa4vzl1YnTOMEDxNODwmm4cImU9yDWIPFSFpEQ7YMxApPheuPUeoYr1oMsgVB7NQ6/03WIUlFqhaPofTocjStdWIaDTzzJ14pUj56Q/5/pcTuiRuP5PNFLjcKZQImUAIcbL8B3fDDR8Oj+0guZaG/F3JsZ5AUb5CIlakyMxDg6uF49gdwKhIyqpybD50oc3siGkdMpK0aFkanNrrX1/JO9OLLEBgShnW4020ju2oZ3alIuM5usu39rB7VrpEz/lyB2I7L0owav45pYoCoVuXFbfUP67N6HdWi85bnLFUvhEMkVX0COP6mYTXGl+K9qM1BLXK09zgeD9GUf2kgiGzj/5YpVA9KFDYXnrVxJ4n2sNiWiNiFouLroCt3AXAIR3c1Bzey63hwygHpC/jolikOjEPN4veia18aKMntQpggYBSmOx8rPwB5GQXcDq3hdqzQMBINFEQ9M8+C3JtxZiEmq7JyTgFTsEWmKzGGIcXGeF5eS/qcdlkghkI4mBRle+qwMdMRQvCDRUv4JQHfbDLKf76iAPqS+5lRemL6CGX3N2ZyBdqqcqp7vCqnHe7H2C4mk7nR8R5R69ZUWUfIis=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(61400799027)(376014)(586017)(34036016)(7049299003)(3109299003)(69100299015)(7149299003)(7146999003)(10067099003)(6143699003)(13003099007)(5143699018)(19003699004)(261028144727099003)(261019132127099003)(261026140227099003)(261022105027099003)(261022113327099003)(261019143827099003)(261019150727099003)(261019141927099003)(261026121527099003)(261009223027099003)(8096899003)(4076899003)(56012099006)(16102099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: e8oDfiDVttVienvxXrj3YTw+g720r4mNd458Qb33AbrDD1I2/GpHBvD6NV5QeXHg2/sNfQ2e3ZVWgHL0so5lDxiAAoYhicWE0cebwdVHJna/rbWQec6QMgAHUvMqYSExqhpZNsvmkRgUemWO8XOon8+fsznXlQmjwqy7ApWWeK/WK55zCfiinQs61EJfYvvoiiIMEiZk4bttQT9d/uWwRR6jKSG2agtuY9QA7W4mUudhUpaAJP9FtV01I+8BNAcA8lIgJbsiBfNpOVR8MRXKz8ncox3gTSvf3rED9+Z6v8R/VwROcbeziePPfR4jvbul7RIqaOnuLuhcrqTJ7xbP8aHmnO931Q/Gp6exQyxcG3InzOII/3JFbrzOPmut59+U/lUV+Dcoz6B1dZ5R7+JDzpW7oYGSpl3ttKm1PMidhNvezTKkfS9DctJ65YwtiEXKU9qRnSmHVw7dlG6QuZzYlCgty6ECuS0vt3XLFSLG0mRupYib5O5atpd2Bt8/pwP6UUW7Mft6bcNuliZ+PRksUw4TIO6E55z3Avhxi93Fw1zjqtIi3sTHV99rpTmSfS+vFUviAScWJdTF1t0k2Y5XnBn3zYugCS1BoQeX9HwjgNTxZRPNws5ep9Bm36VOPKWEMN4pG6LWoLLE2k3R4/mwTg==
X-OriginatorOrg: meoeur01exo.onmicrosoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: HttpSubmission-VI0P189MB3189
X-MS-Exchange-CrossTenant-Id: 94aaa55f-12e2-4dd3-99c0-5b8a3210047b
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 02:06:50.0572 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 712fb6ea-160d-46fc-4cba-08df5986ea49
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB3189
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=0.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_FONT_LOW_CONTRAST,HTML_IMAGE_RATIO_08,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--=-vD6oqRZrPslJJDn7TzP7lA==
Content-Type: text/plain; charset=utf-8


Microsoft header logo
Finish creating your account with your verification code
========================================================

Here is your verification code for Microsoft:


835051
------

To finish creating your account, enter this code on the sign-up page.

Privacy Statement
https://go.microsoft.com/fwlink/?LinkId=521839

Microsoft Corporation, One Microsoft Way, Redmond, WA 98052

Microsoft footer logo
--=-vD6oqRZrPslJJDn7TzP7lA==
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html lang=3D"en-us" xmlns=3D"https://www.w3.org/1999/xhtml" xmlns:o=3D"urn=
:schemas-microsoft-com:office:office"><head>
    <meta charset=3D"utf-8">
    <meta name=3D"viewport" content=3D"width=3Ddevice-width,initial-scale=3D=
1, maximum-scale=3D1.0">
    <meta name=3D"x-apple-disable-message-reformatting">
    <meta http-equiv=3D"X-UA-Compatible" content=3D"IE=3Dedge">
    <meta name=3D"eventId" content=3D"commerce-commercial-stores-signup-ux-=
verification-code">
    <meta name=3D"messageId" content=3D"9e240018-fde7-461e-b93d-ecdc1c7e843=
e">
    <meta name=3D"cloud" content=3D"AZ">
   =20
   =20
   =20
    <title>
        Finish creating your account=20
    </title>
    <style id=3D"mediaqueries">.desktop {
  display: table;
}

.mobile {
  display: none;
}
.mobile th, .mobile td {
  display: block !important;
  border-bottom: none !important;
}

@media screen and (min-width: 640px) {
  .desktop {
    display: table !important;
  }
  .mobile {
    display: none !important;
  }
}
@media screen and (max-width: 640px) {
  .object-table {
    width: 100%;
  }
  .desktop {
    display: none !important;
  }
  .desktop-only {
    display: none !important;
  }
  .mobile {
    display: block !important;
  }
  .mobile th {
    display: block !important;
    border-bottom: none !important;
  }
  .object-table th {
    width: 100% !important;
    padding-bottom: 0px !important;
    padding-top: 6px !important;
    border-top: 0px !important;
  }
  .object-table td {
    width: 100%;
    display: block;
    border-bottom: none !important;
    border-top: none !important;
  }
  .object-table td::before {
    content: attr(data-label);
  }
  .object-table thead {
    display: none !important;
  }
  .object-table span {
    font-weight: 400 !important;
    margin: 8px 0px 0px;
    display: block !important;
  }
  .nameValueList th, .nameValueList td {
    display: block;
  }
  .nameValueList {
    width: 100% !important;
  }
  .nameValueList tr:first-child td {
    border-top: 0px solid #c9c9c9 !important;
  }
  .nameValueList tr:last-child th {
    border-bottom: 0px solid #c9c9c9 !important;
  }
  .nameValueList tr:not(:first-child) td {
    border-top: 0px solid #c9c9c9 !important;
  }
  .nameValueList td {
    border-top: 0px solid #c9c9c9 !important;
    padding-top: 0px !important;
    width: calc(100vw - 64px) !important;
  }
  .nameValueList th {
    padding-bottom: 0px !important;
    width: calc(100vw - 64px) !important;
  }
}
@media only screen {
  a[x-apple-data-detectors] {
    color: #323130 !important;
    text-decoration: none !important;
    font-size: inherit !important;
    font-family: inherit !important;
    font-weight: inherit !important;
    line-height: inherit !important;
  }
}</style>
    <!--[if mso]>
            <style class=3D"inject">
                table {border-collapse:collapse;border-spacing:0;border:non=
e;margin:0;}
                div, td {padding:0;}
                div {margin:0 !important;}
                table.mobile {
                    display: none !important
                }
                a {text-decoration: none;}
                a {color: '#0078D4'}
                .secondary a { padding: 12px 20px !important;}
                li {
                    text-align:-webkit-match-parent;
                    display:list-item;
                    text-indent: -1em;
                    margin-left: 24px;
                }
                .desktop {
                    display: block !important;
                }

                .footerRow {
                   .link {
                        text-decoration: underline !important;
                    }
                }
                .nameValueList, .object-table, div.html table {
                    color: #323130;
                    border-collapse: collapse;
                    width: 100%;
                    margin: 16px 0px;

                    th {
                        text-align: left;
                    }

                    th, td {
                        border-collapse: collapse;
                        padding: 4px 8px 4px 0px;
                        vertical-align: top;
                    }

                    td {
                        font-weight: 400;
                    }

                    .iconImage {
                        height: 14px !important;
                        width: 14px !important;
                    }
                }
                p.breakWord, ul.breakWord li, ol.breakWord li, table.breakW=
ord td, a {
                     word-break: break-word !important;
                     hyphens: auto;
                    -ms-word-break: break-word !important;
                }
                .emailBody h1, .emailBody h2, .emailBody h3, .emailBody h4,=
 .emailBody h5, .emailBody b, .emailBody .nameValueList th, .emailBody .obj=
ect-table th, .emailBody div.html table th, .header-right-column, .ctaButto=
n strong {
                    font-family: Segoe UI Semibold, Segoe UI, Roboto, "Helv=
etica Neue", Arial, sans-serif !important;
                    font-weight: 400 !important;
                }
                .emailBody .iconImage{
                    display: block;
                    padding-right: 8px;
                    vertical-align: middle;
                }
            </style>
            <noscript>
                <xml>
                    <o:OfficeDocumentSettings>
                    <o:PixelsPerInch>96</o:PixelsPerInch>
                    </o:OfficeDocumentSettings>
                </xml>
            </noscript>
            <![endif]-->
</head>
<body style=3D"margin:0;padding:0;word-spacing:normal;background-color:#fff=
fff;">
    <div class=3D"preheader" style=3D"font-family: Segoe UI, SegoeUI, Robot=
o, &quot;Helvetica Neue&quot;, Arial, sans-serif;display: none;visibility: =
hidden;opacity: 0;color: #f4f4f4;height: 0;width: 0;line-height: 1px;font-s=
ize: 1px;max-height: 0;max-width: 0;overflow: hidden;mso-hide: all">Get you=
r verification code and enter it on the sign-up page.&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</div>
    <div class=3D"wrapper ltr" dir=3D"ltr" role=3D"article" aria-roledescri=
ption=3D"email" lang=3D"en" style=3D"font-family: Segoe UI, SegoeUI, Roboto=
, &quot;Helvetica Neue&quot;, Arial, sans-serif;text-size-adjust: 100%;-web=
kit-text-size-adjust: 100%;-ms-text-size-adjust: 100%;background-color: #ff=
ffff">
        <table role=3D"presentation" style=3D"font-family: Segoe UI, SegoeU=
I, Roboto, &quot;Helvetica Neue&quot;, Arial, sans-serif;width: 100%;border=
: none;border-spacing: 0">
            <tbody><tr>
                <td align=3D"center" style=3D"padding:0;">
                    <!--[if mso]>
                <table role=3D"presentation" role=3D"presentation" align=3D=
"center" style=3D"width:600px;">
                    <tr>
                        <td>
                            <![endif]-->
                    <table role=3D"presentation" class=3D"emailMessage defa=
ult" style=3D"font-family: Segoe UI, SegoeUI, Roboto, &quot;Helvetica Neue&=
quot;, Arial, sans-serif;max-width: 640px;margin: auto;width: 100%;border: =
none;border-spacing: 0;text-align: left;font-size: 16px;line-height: 22px;c=
olor: #363636">
                       =20
                        <tbody><tr class=3D"headerRow" style=3D"padding: 24=
px;font-size: 18px;font-weight: 600;line-height: 61px">
    <td style=3D"direction: ltr;padding: 20px 24px;border-spacing: 0">
        <table role=3D"presentation" style=3D"font-family: Segoe UI, SegoeU=
I, Roboto, &quot;Helvetica Neue&quot;, Arial, sans-serif">
            <tbody><tr style=3D"color: #6A6A6A">
                <th align=3D"left" class=3D"headerLogo" valign=3D"middle" s=
tyle=3D"text-decoration: none;padding: 20px 0px">
                    <img height=3D"21" width=3D"auto" src=3D"https://images=
.ecomm.microsoft.com/cdn/mediahandler/azure-emails-templates/production/sha=
red/images/templates/shared/images/logos/microsoft-logo-2x.png" alt=3D"Micr=
osoft header logo" class=3D"microsoft" style=3D"border: none;text-decoratio=
n: none;color: #363636;height: 21px;width: auto;display: block;border-width=
: 0" border=3D"0">
                </th>
        </tr></tbody></table>
    </td>
</tr>
                       =20
                        <tr class=3D"bodyRow">
                            <td style=3D"padding: 0px 24px; font-size: 0; b=
ackground-color: #ffffff; border-bottom: 1px solid #f0f0f5; border-color: r=
gba(201,201,207,.35);">
                                <!--[if mso]>
            <table role=3D"presentation" role=3D"presentation" width=3D"100=
%">
                <tr>
                    <td style=3D"padding-bottom:20px;" valign=3D"top">
                    <![endif]-->
                                <div class=3D"emailBody" style=3D"font-fami=
ly: Segoe UI, SegoeUI, Roboto, &quot;Helvetica Neue&quot;, Arial, sans-seri=
f;display: inline-block;width: 100%;vertical-align: top;margin-bottom: 12px=
;font-size: 14px;line-height: 22px;min-height: 36px;color: #323130;overflow=
-wrap: break-word;-ms-hyphens: none;hyphens: none">
                                    <h1 style=3D"margin-top: 0px;word-break=
: keep-all;hyphens: none;line-height: 36px;margin-bottom: 16px;color: #1110=
0F;font-size: 28px;font-weight: 600;text-transform: none;font-family: Segoe=
 UI Semibold, SegoeUISemibold, Segoe UI, SegoeUI, Roboto, &quot;Helvetica N=
eue&quot;, Arial, sans-serif">Finish creating your account with your verifi=
cation code </h1>
                                    <p style=3D"font-family: Segoe UI, Sego=
eUI, Roboto, &quot;Helvetica Neue&quot;, Arial, sans-serif;margin-top: 0;wo=
rd-break: keep-all;-ms-word-break: keep-all;font-weight: 400;line-height: 2=
0px;font-size: 14px;margin-bottom: 12px">Here is your verification code for=
 Microsoft:<br></p>
                                    <h2 style=3D"font-weight: 600;margin-to=
p: 0px;font-family: Segoe UI Semibold, SegoeUISemibold, Segoe UI, SegoeUI, =
Roboto, &quot;Helvetica Neue&quot;, Arial, sans-serif;word-break: keep-all;=
hyphens: none;line-height: 32px;font-size: 24px;margin-bottom: 16px">835051=
</h2>
                                    <p style=3D"font-family: Segoe UI, Sego=
eUI, Roboto, &quot;Helvetica Neue&quot;, Arial, sans-serif;margin-top: 0;wo=
rd-break: keep-all;-ms-word-break: keep-all;font-weight: 400;line-height: 2=
0px;font-size: 14px;margin-bottom: 12px">To finish creating your account, e=
nter this code on the sign-up page.</p>
                                </div>
                                <!--[if mso]>
                    </td>
                </tr>
            </table>
            <![endif]-->
                            </td>
                        </tr>
                       =20
                       =20
                        <tr class=3D"footerRow">
    <td class=3D"footerContainer" style=3D"direction: ltr;padding: 23px 24p=
x 24px 24px;font-size: 12px;background-color: #F0F0F0;color: #484644;line-h=
eight: 10px">
       =20
        <p style=3D"font-family: Segoe UI, SegoeUI, Roboto, &quot;Helvetica=
 Neue&quot;, Arial, sans-serif;color: #484644;font-weight: 400;font-size: 1=
2px;line-height: 16px;mso-margin-top-alt: 0px;mso-margin-bottom-alt: 12px;m=
argin-top: 0px">
            <a class=3D"privacyStatement link" href=3D"https://eur.safelink=
.emails.azure.net/redirect/?destination=3Dhttps%3A%2F%2Fgo.microsoft.com%2F=
fwlink%2F%3FLinkId%3D521839&amp;p=3DbT05ZTI0MDAxOC1mZGU3LTQ2MWUtYjkzZC1lY2R=
jMWM3ZTg0M2UmdT1hZW8mbD1md2xpbms%3D" target=3D"_blank" title=3D"Privacy Sta=
tement" style=3D"font-family: Segoe UI, SegoeUI, Roboto, &quot;Helvetica Ne=
ue&quot;, Arial, sans-serif;color: #484644;text-decoration: underline;margi=
n-top: 0px;margin-bottom: 12px;display: inline">Privacy Statement</a>
        </p>
            <p class=3D"address" style=3D"font-family: Segoe UI, SegoeUI, R=
oboto, &quot;Helvetica Neue&quot;, Arial, sans-serif;color: #484644;font-we=
ight: 400;margin-top: 8px;margin-bottom: 12px;font-size: 12px;line-height: =
16px;mso-margin-top-alt: 8px;mso-margin-bottom-alt: 12px">
                Microsoft Corporation, One Microsoft Way, <span class=3D"no=
-wrap">Redmond, WA 98052</span>
            </p>
        <img height=3D"21" width=3D"" class=3D"logo-microsoft" src=3D"https=
://images.ecomm.microsoft.com/cdn/mediahandler/azure-emails-templates/produ=
ction/shared/images/templates/shared/images/logos/microsoft-logo-2x.png" al=
t=3D"Microsoft footer logo" style=3D"direction: ltr;height: 21px;display: b=
lock;border-width: 0" border=3D"0">
        <img height=3D"" width=3D"" src=3D"https://eur.safelink.emails.azur=
e.net/trackingpixel/?p=3DbT05ZTI0MDAxOC1mZGU3LTQ2MWUtYjkzZC1lY2RjMWM3ZTg0M2=
UmdT1hZW8%3D" alt=3D"" role=3D"presentation" style=3D"direction: ltr;positi=
on: absolute">
    </td>
</tr>
                    </tbody></table>
                    <!--[if mso]>
                        </td>
                    </tr>
                </table>
                <![endif]-->
                </td>
            </tr>
        </tbody></table>
    </div>

</body></html>=

--=-vD6oqRZrPslJJDn7TzP7lA==--
