Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAC4606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 05:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=microsoft.com header.i=microsoft-noreply@microsoft.com header.a=rsa-sha256 header.s=s1024-meo header.b=o2HSTNH/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED19010E04F;
	Mon, 14 Dec 2026 05:14:41 +0000 (UTC)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11021089.outbound.protection.outlook.com [52.101.65.89])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8432310E04F
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:14:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=alk2ar1USGNBgKB3nbmRgbi1xuumneFgpcfDCsOkOoqfS543GdQK3P12dfB3yt2M5jRwoeRHAHBGGiVROqjF2P9lwA3aJOA8kYDSA3nMCCaUar9GooeKfJKUAB+eF3dPEn+D7s9ilO4uLcWiphw78oeH3B9zPQ4k6tNLVVqbhydp5DpYVjOEf4uq0Mg5zOn8AJ6SCR9oAZSVQbpXBIZS9yAcdLmH1YTi7jPTQVN8qhd1RwIZYVUHgqUhVeqw7mx1fm2eZZbFtXtZscGSmTwtKYryvkSVvBEMenilwNwJ5PPPc82ZoTlp0kV7n/yrE9okxXoImiFMp8QxSFbvkJFsHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+1d+yIaJoxWOf3X8p2dir37NYAXsAC4o6bG5amm05MI=;
 b=W4spnlxdCzl7ieLfmzUfZm5OWIb+fifwq3OF4hXUkjb2FeyavK5UI73y2t8WPcxcdd0IvbQLWbGKcAN/OkjNQOhHpdhif+bKoKK+acleOlTHIa/6yeIhj0/ouV1lbULxsC56kSd4B893OQnUY/6BtgfKOv7jl1qEHEAah069Jmzw7qMiktqfHFAXsP+AXJagdD5N9tHNrc174PcNQtJcHms0x+3Z5Mv+sRQgEljdAo0jzeOBumoppi3qk0jEbsvUaD9SzcKf446AvNlAnVGSWpvNDfwSIKFsk/9GjHPKqSqyEbARBz2WvYWcnFx/bXhqpbKAA9yRkghtpFdT2pQpKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
Received: from outlook.office365.com (2603:10a6:102:37d::22) by
 AS8P189MB2418.EURP189.PROD.OUTLOOK.COM with HTTP via
 PA7P264CA0421.FRAP264.PROD.OUTLOOK.COM; Mon, 14 Dec 2026 05:14:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=microsoft.com; s=s1024-meo;
 c=relaxed/relaxed; i=microsoft-noreply@microsoft.com; t=1797225273;
 h=from:subject:date:message-id:to:mime-version:content-type;
 bh=+1d+yIaJoxWOf3X8p2dir37NYAXsAC4o6bG5amm05MI=;
 b=o2HSTNH/HXu7+8F2vM7wFYHAiQc/h6nCvJJ+Z/A8OpwvgD3qcxQTdAjz7ASQ7sYEW/LBWR8tqVz
 4ivuHIQoxE75I0I76N+GRnnvtgmesCh7qW6BuhCSmF76MOzVDX0F+S27cXyJO29HBesGhbVf7HVbn
 XcECHLepJTLPRAZueuc=
From: Microsoft <microsoft-noreply@microsoft.com>
Date: Mon, 14 Dec 2026 05:14:33 +0000
Subject: Finish creating your account
Message-Id: <eur-cu01_ef9df00e-34a5-463e-bf85-9a6b2a563016@meo-prod.az.westeurope.microsoft.com>
To: dri-devel@lists.freedesktop.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="=-ngiBPg3/w32slqh4Uo2zBg=="
X-MS-PublicTrafficType: Email
client-request-id: d6f91ff9-0feb-4c15-bb0d-e5f123d8303b
request-id: 3d799b6f-0228-00c4-6a76-317e0900a3c3
X-MS-TrafficTypeDiagnostic: AS8P189MB2418:EE_MeoEmail
X-MS-Exchange-SenderADCheck: 0
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|3109299003|7049299003|69100299015|586017|34036016|376014|7149299003|61400799027|56012099006|5143699018|261009223027099003|19003699004|8096899003|4076899003|6143699003|13003099007|16102099003|18002099003|7146999003|261028144727099003|261022113327099003|261019132127099003|261019141927099003|261022105027099003|261026140227099003|261026121527099003|261019150727099003|261019143827099003|10067099003;
X-Microsoft-Antispam-Message-Info: gQ4MayhlB6GTKTZZqEKFARwM7HRb6UKdr+s9CX4HGi10iequHyohwmmPgauaVmk7DV+7U8+4Hr0Rw/OhmUz8wN+ma7aJHK2IA8EKrj5yNzFQWj6d9Oqk7Cf2OioQEn60lUfuaQuppgF0lfVjo0eJus/yFgkpOF6bTqQJDuWiYtGD+RALtCHTg/A5uzKV4MgtKz0grGT3oPQflxP9Jq9M8vzO8ufMY9eNN1YMJ3ToI0STWHjv3FTL20Yf1jBDLvmRPNeESKpEUpDQY392zP53gTkZAHQscYHnPaSYCE8lKUZTFvsmlmKYfepd1VUs9SSAcnovIZvOArg8EKvOyGcCGmFcAY/Y+V1Gtn/JWi87ON5vNwkXjIIoDizkqw95fd4hC4X2j0WXDocSaNME6q4b4nvOsy53nVYGms3xK/skJh9BIZOJSi+iECWmUU4fZUdUC7TuyyT2LCLmfdqenvUwHGAPzdXDyxHhp6ntt3b5yECJU0Lf4SVNKDRRjEWDvOS3vHW7tGazm+dvuOkGiXiqmYjgS5cIkYnPCeVV9/XlAcHhOzzyHrmpM7OUSoXDjZv15n7ZYmJQpX0WSEQ4f8DznMm4vsGjopnNrbQeWOvLPzuFHkfd9fj4DuqKRgFKxBDow4KmzdjL8VaGETZ4t1IxI9/hqLWU8mEkF+X7SoCiT7tz1h4HPF3CGa3AVW3N/mgYreX22Ekh/67VsGpLIyuc/d7HOMXcrCOeBkeuruL7dBc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(3109299003)(7049299003)(69100299015)(586017)(34036016)(376014)(7149299003)(61400799027)(56012099006)(5143699018)(261009223027099003)(19003699004)(8096899003)(4076899003)(6143699003)(13003099007)(16102099003)(18002099003)(7146999003)(261028144727099003)(261022113327099003)(261019132127099003)(261019141927099003)(261022105027099003)(261026140227099003)(261026121527099003)(261019150727099003)(261019143827099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vwXN57O+Gw7lI0fYY0n/Cz1DAuue26WFVYtfoz62D8EppEnrNHEculNDk3WPhKVDPFxdaQdykAYBNyuWW9Ait/73c9NZmRf/MvOl7RMjBCS2lj3YlZjBK7DN9lfL6oiA12YuDIHChDnlcsm6HbGu0O9hArIEmkwazlRZIPAU9ZN5NPBgSFBaS4BRu7S8VCVdsIIzGqo9xg2dItyxzXUw+WPigBXkHi0w9a7dbb2sxbwd18zCB6tzrdrh+gRatnB233B5DWq23jKmLLlU8hFaLoJa92jyrWZb5wJiSyR7zIt0waQsI6jo+NJ2XfTEpWlptfpzhWgz9wime2FaFL6VpJldhCfMdJ9pUB2Ys7/S2e4LJVoqGgph8DERAS/k9+eMtbq4OP3XgBSgqrohqo269eendbjs7nfHdO3WCsM0IJqD7mTDGzMjxneNW8PDZB1FPuEAM0THQqa56VUthT8xOeZHaKKp8e32KHXhaS0LXLXmA661tK5iTC9ZwPguSGTZhvhn8n3+m7qe95Csi5mMf7MyfDsN98jSutED2LGM33TPZpUC1Q2XF13zBDUao7M+l00bM7Q3SA/6CJzplDdkXEOlvgAfSyY2ECaDmk9HeQjEwBbaFFSh4eFZagyddpeRnL2AYPfgVNABANVQ0kZa6A==
X-OriginatorOrg: meoeur01exo.onmicrosoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: HttpSubmission-AS8P189MB2418
X-MS-Exchange-CrossTenant-Id: 94aaa55f-12e2-4dd3-99c0-5b8a3210047b
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 05:14:33.4793 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ca224bd-ce62-4384-8505-08df59a123d0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2418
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

--=-ngiBPg3/w32slqh4Uo2zBg==
Content-Type: text/plain; charset=utf-8


Microsoft header logo
Finish creating your account with your verification code
========================================================

Here is your verification code for Microsoft:


812567
------

To finish creating your account, enter this code on the sign-up page.

Privacy Statement
https://go.microsoft.com/fwlink/?LinkId=521839

Microsoft Corporation, One Microsoft Way, Redmond, WA 98052

Microsoft footer logo
--=-ngiBPg3/w32slqh4Uo2zBg==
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
    <meta name=3D"messageId" content=3D"ef9df00e-34a5-463e-bf85-9a6b2a56301=
6">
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
hyphens: none;line-height: 32px;font-size: 24px;margin-bottom: 16px">812567=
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
fwlink%2F%3FLinkId%3D521839&amp;p=3DbT1lZjlkZjAwZS0zNGE1LTQ2M2UtYmY4NS05YTZ=
iMmE1NjMwMTYmdT1hZW8mbD1md2xpbms%3D" target=3D"_blank" title=3D"Privacy Sta=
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
e.net/trackingpixel/?p=3DbT1lZjlkZjAwZS0zNGE1LTQ2M2UtYmY4NS05YTZiMmE1NjMwMT=
YmdT1hZW8%3D" alt=3D"" role=3D"presentation" style=3D"direction: ltr;positi=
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

--=-ngiBPg3/w32slqh4Uo2zBg==--
