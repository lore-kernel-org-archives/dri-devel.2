Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5395E606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 05:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=microsoft.com header.i=microsoft-noreply@microsoft.com header.a=rsa-sha256 header.s=s1024-meo header.b=M4b1PnXq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90D4E10E11E;
	Mon, 14 Dec 2026 05:45:30 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11023120.outbound.protection.outlook.com [52.101.72.120])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4264510E11E
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:45:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gKAwoIV4KkE9hu1nTjMZiveRNThzSrP6/vc6urBe3q4xR8bm9FKvekn8Uhxlt0LvC3cQnWu/nFyAXdMwJ2XaAAkfBciDMpG3mSbyQ8a++TnFfCuin9lCgedDtHUW3CANM5Gnp1HpJ/kDPCzolCsy//VE1ecOI6g/jY8pNDhsphlE4h/nY8phkZzmUHUhA6w+K7hbIvxKjxLQCNZ1n00v+rJdx24lR/E7L/EsgckQXv186BEgBaA++FyOx4k/ZEfZienaLFA4p1/ILkns+X2P1sthDThiPbg9rxuK9aUR056Dm24olgQKW2HZIT6lIiz5uVFJISoEX6kYtdVCNm02gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WH/6dXKaQicAzN8RWVEgwbC3PP4b61d029Epqz4sQcE=;
 b=zW8sZ8X+vj5u/avguHOF9eGype80J4n53LaxY2v/Vizq1P9jLd/xJu63HPNOmkNSNTQs35i5Mgnk6cprH+E+aoPBz6JOb1TIti8gq+K5xvaUGLoeC+fOBlSVUwyGJdmXNIyoxUTfMeyYRITWsVpBJ+rm2M41hAyqOcqn8OV959sntbjsQRsLNSFSDrvo7AZLjurW2FcP7Add2mwPuDDZnocvhYv0mdj6NN7cWmtD2DvBmeeMg51OCxKyLLtpVlXZT74Lq4miIbb/U/DApqyRaKBPyInBcUWoNVwJm0wCvEAHjhIuZ6am53VXnpYosWLywDKJgLOHUTgz0+p3Fo+LMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
Received: from outlook.office365.com (2603:10a6:158:400::47c) by
 AS1P189MB1839.EURP189.PROD.OUTLOOK.COM with HTTP via
 GV2PEPF000480A3.SWEP280.PROD.OUTLOOK.COM; Mon, 14 Dec 2026 05:45:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=microsoft.com; s=s1024-meo;
 c=relaxed/relaxed; i=microsoft-noreply@microsoft.com; t=1797227121;
 h=from:subject:date:message-id:to:mime-version:content-type;
 bh=WH/6dXKaQicAzN8RWVEgwbC3PP4b61d029Epqz4sQcE=;
 b=M4b1PnXq0WTcv65uk/JI6SfdOt0UlbPRrVxffnqmtyondB5k/SXyjvptOQZrmGvOkZ6H/4KURyj
 sdm73IicKw7Mk5ABKUOLA2jdD/oY8kkpT4pa8iIZFByR/NjbSaKoIaC+TpMQZMHhDpxHE97sdiAzy
 oTuWoJdvIv3nloNgnxo=
From: Microsoft <microsoft-noreply@microsoft.com>
Date: Mon, 14 Dec 2026 05:45:21 +0000
Subject: Finish creating your account
Message-Id: <eur-cu02_3d24e59e-8e36-4f11-98dc-917655185fa0@meo-prod.az.westeurope.microsoft.com>
To: dri-devel@lists.freedesktop.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="=-uyJlT4eZ5hmDeXchLPIRkA=="
X-MS-PublicTrafficType: Email
client-request-id: f9b53260-7927-4b70-9f85-f15d55d3c49d
request-id: d4a4bd01-1dbd-fb64-2738-289501c9f7a3
X-MS-TrafficTypeDiagnostic: AS1P189MB1839:EE_MeoEmail
X-MS-Exchange-SenderADCheck: 0
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|34036016|376014|586017|61400799027|3109299003|69100299015|7049299003|7149299003|56012099006|5143699018|19003699004|261009223027099003|4076899003|8096899003|6143699003|13003099007|16102099003|18002099003|261019132127099003|261026121527099003|261019143827099003|261019141927099003|261028144727099003|261019150727099003|261026140227099003|261022105027099003|261022113327099003|10067099003|7146999003;
X-Microsoft-Antispam-Message-Info: GyTyauO7SfZ+CDkBNKXHbsRwTe4GQSigQjPdnWU2rN5izu42KIl3Xw+apEGiSwEzFTZWsY+aKcn226uPZBpBsYjJSsHs0cubmkoP69bS/pQG304JGf/kdeF2nEAHq0mj941HX4QHdaTYU1q6VK8wycJ5swVnCptUfS3TzDuJnH7nmwPlElLzK3nYwFLJIyPYoLzrs7ZyhazWHYO+WsTnrmbjQwKtVME60JkCWbW3LQWnkh0z8Fmh6XysoQKAaRUCzxnCuEKq2FSfyUWrusiWiZWPLu1e7Dcq9HsXqeC6mnxfJKSPUFUE4RdW13LpzWs1gsHnuGZHGDw3sX+6GsyUxBU1UWbDH6Flz6J5CtF2mf29JZD3jH5ipRRbP5V2bnu02bN1S4lWKVXGAs0jnzlr0GBXd5+3QbomjIjygQp/elZsf+SQxLRryoRyDdd0BJIRGnunr1oET9ZGnsvnygI5XJBeYw5nY1pqx6SiUs9fiMuU1jZLteNG3YDnHwciOWHWQwxK/paJ5T5aQq9SZ1Ju7J4uBml1mhw5M9kD3JjsgH5g9r/Wt3Cwp6QFLKJ+nikQlTbHObJahRMgg/6JfB7+Li6DzyHceq/M1jZ8j2DmZSPqXk71bJcYqkw7MxafoSMJ4D+oJtBfSWhcIVtdDVwnVwrAuudQwkn8qXm3eRB+nOkPKCQlrRixfoTREqGeLaDUS4JxCdt08nepQL0QpxM34zggdpvpx/txtc7tGHSaZJw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(34036016)(376014)(586017)(61400799027)(3109299003)(69100299015)(7049299003)(7149299003)(56012099006)(5143699018)(19003699004)(261009223027099003)(4076899003)(8096899003)(6143699003)(13003099007)(16102099003)(18002099003)(261019132127099003)(261026121527099003)(261019143827099003)(261019141927099003)(261028144727099003)(261019150727099003)(261026140227099003)(261022105027099003)(261022113327099003)(10067099003)(7146999003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1XwqY5csn4WSWpmWNDvVAoDhzdSbcYwu2iLkWjVdWZ3lsyeY6Mnn3IET+lQp6EP+nP7QFt/hS5bfyvwDEhsPPTon8Ny3hLErkD9IsrtwC+RaIH4GRFPs+LDOJRWztVGfPWP/ElMPJGFFHLKhvFfz3tAA2mjCbS6ylFKnx5Vt5pJjBkPDUxFQtlVx6AZEpjHUWv6NRDNXg2O/EuUwNZk7yI4q5+hkOrnnLOyziE+QTLxMhZfPaW4N3rgfZD7NuT+rlW/YPc0BmzBwixEC0789/j1rKVxo7hKmD8oCfrDA3mbDdCZUgWpCv8NlJlBroxaC6gAzdEvxpg/wZh5syRBbTdek431auZzTCbjkk033iDDtY/EneUSQFcR3mI9RH4qaAG6vs9x36FQWCqQI3oEi4MF9s1gy3/E3A8VCp53gpYHSQzP/OI/ZG9fcxdCqlrDBx3gTmoaJTcnC1VWscDCNZJobKoMKf2mhaoZr+iQcId/GhAnIzTJKPoMesNChtYUNnXj7UEvd9tZ69gnXipwFyRiqZveTglw97YuYQEK/PdEuh2yctEsvuE3DlxlcE2c/+VdvGZ3wtKSCWzyiULinqYK9+hZIUKCE+HWyyWTiGboLB2FznI89WrCNVAExXiumWcBWAaT4VD3sZqJEwfBkyg==
X-OriginatorOrg: meoeur01exo.onmicrosoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: HttpSubmission-AS1P189MB1839
X-MS-Exchange-CrossTenant-Id: 94aaa55f-12e2-4dd3-99c0-5b8a3210047b
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 05:45:21.6636 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c408d26-119f-47ed-2e96-08df59a57175
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1P189MB1839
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

--=-uyJlT4eZ5hmDeXchLPIRkA==
Content-Type: text/plain; charset=utf-8


Microsoft header logo
Finish creating your account with your verification code
========================================================

Here is your verification code for Microsoft:


542892
------

To finish creating your account, enter this code on the sign-up page.

Privacy Statement
https://go.microsoft.com/fwlink/?LinkId=521839

Microsoft Corporation, One Microsoft Way, Redmond, WA 98052

Microsoft footer logo
--=-uyJlT4eZ5hmDeXchLPIRkA==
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
    <meta name=3D"messageId" content=3D"3d24e59e-8e36-4f11-98dc-917655185fa=
0">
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
hyphens: none;line-height: 32px;font-size: 24px;margin-bottom: 16px">542892=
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
fwlink%2F%3FLinkId%3D521839&amp;p=3DbT0zZDI0ZTU5ZS04ZTM2LTRmMTEtOThkYy05MTc=
2NTUxODVmYTAmdT1hZW8mbD1md2xpbms%3D" target=3D"_blank" title=3D"Privacy Sta=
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
e.net/trackingpixel/?p=3DbT0zZDI0ZTU5ZS04ZTM2LTRmMTEtOThkYy05MTc2NTUxODVmYT=
AmdT1hZW8%3D" alt=3D"" role=3D"presentation" style=3D"direction: ltr;positi=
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

--=-uyJlT4eZ5hmDeXchLPIRkA==--
