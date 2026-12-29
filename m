Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E304606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=HKS8GWjc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C877610F64E;
	Tue, 29 Dec 2026 14:48:31 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010042.outbound.protection.outlook.com [52.101.229.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83B3F10E768
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:48:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=peXI0yvhDT87/fdq+tXUIelf/hoF+/2Hcs11zxQ4B3xv+FGyzJM9K8VCqCPsir04NgyjMU9GH+/gbVuRpcs1IWQEp5UetuWtArGR20l5wCabWTkLKspfzL0qMKLTmp++iTbgfoGD+4KMJO96ypHH9M6FchCS6Tod03IfXGNlB/sg2ru5FHo3SSQ95d7ro+P+NxtfOGN1umbUUwVhZxPyphbZ+dhcOpQqDY/uXRAW42LZl4aKYoXbXVH2JNbyjY5tM5zWNftn90CytKAftAFtFodZBIonVSopfe1+lm8XJz5RjdbpwFioOIXz+44RZ7RD/qCkCyvIA8UIJ7TH7UcACQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4o6eIhRP9YiRuyYMHgDTIMdHwoXrIMd5d3P6UB9bIpU=;
 b=d/FqZDQr4TdQXcEC+5/wBmKSVtbV1djyeBh/SElT5BAO+AUhsu5RsGPMlUWjdLpl3sBYSMaYxazNY94hrWOmoI9/FG6RLuOXqjWdUe/ZHJDOHxJibnZGJuAhz51XmAbZNhUxQq5IwHvh92n40t+Jql1OYmPyXtBSDatQm3lmv2H29RAY63MN+Zyu4l4asb5E/WIZK0RuB6qzT9dV6IE951OAGEJb2xaYy0j3oHnKJB51Zgj64uMA/h19lPCvA+Nd5XWd1ju2wAm5mpJy8GLPXjlnzxTtST/lA7wp9lykJKQeKo0tZ/RtBmWOY9JjMCO8ZsK5CDIrMxLtCS4mt2z4Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4o6eIhRP9YiRuyYMHgDTIMdHwoXrIMd5d3P6UB9bIpU=;
 b=HKS8GWjc2kSrusoNMaeyGZIr/oSAJcfZcX9I8BwQG8o39qWhF7AKYvvOACK9MD8TMmzb8DQTbmlSy33tt2HJQeg7PAGU+66qWrVdiPBPytyyQTGSg0rpI5gce6pGNo5fV3PqcnJPNGUbS1c8rgjb0/b6XzwVEi/P3ezf0UiOzmw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYRPR01MB16155.jpnprd01.prod.outlook.com
 (2603:1096:405:2e3::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 14:48:22 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0779.007; Tue, 29 Dec 2026
 14:48:22 +0000
Date: Tue, 29 Dec 2026 15:48:11 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v12 07/13] drm: renesas: rz-du: Make the CRTC index
 relative to the DRM device
Message-ID: <azPIKyHxeoZ5ZUI9@tom-desktop>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <d0f321752f97437d9ed06c1cee93b0afc2d80f27.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <sashiko-outbox-286068@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286068@kernel.org>
X-ClientProxiedBy: LO6P123CA0048.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:310::15) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYRPR01MB16155:EE_
X-MS-Office365-Filtering-Correlation-Id: 244f82a9-48be-4c78-fce8-08df65bac8bd
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|52116014|376014|261223233116899003|18002099003|22082099003|38350700014|10067099003|261022105027099003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|4143699003|5023799004|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: nnG7iwoWGsNPn/mviAzjMn3jYxVLv2WeL+W79blXXkh+X2kdhx6Lf0PNLqocl40ZyrAhZhrE3WX31NAgcMhx1mp6uGM9CpWotFm9apwdAewgikZWr2r1pB8pvqSXnqTbSe2ssTKj5GXDBhZQYi+lWKdlYO11hHpQd8Tkp9lve0Hzop/NPazjPwaTyyYGc+AB3+48CPxU8bnmZER4Rhb4JxALC3xjzycF7K/YLFDs4xZbZ7bZ3A6GUJcrMuybp3LtqQgSHuCLonupQ7aXUdDVPXtx+yEGgg+DR0cW2SkAIXFrVuCPwX7H5IMB4y1p1Cf3WmhoNa40AKkUrRdnWOyW5Tb96nLWIJtwknfoJEPfLfRDYtGE2eCjBf89m4dNZIchlN2hugMkBcrTwQ/iwwKsLdFropeUQUNZran8kgkH7kGYIVz1ywUOn2HIbXk27oUeqekVmKGbtv5PKRycHHE0Ii1iGfTCMSqOl7XIT7H9VDMJZBQJ/KBGLvYeOUoqilIIKMylaIDedhmb0WLL+Ps2a3veZXjXfT7LfDyy2AlFyEYRxpkuKCEclqF3bOm6RW8MyDpe5Xh05zCb540lA55vywdc/sC6j0hpxClOiz1Zm9ZXE7tt59rLWe3b85BWcPOzd8hTy4Dbifs2fJC1xauzqlmxRZ9uwFWSyptClAM1UTs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:OSOPR01MB295138.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(261223233116899003)(18002099003)(22082099003)(38350700014)(10067099003)(261022105027099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?R+wfBmGN57Hg3Fzv/O7ZGL+o1B94kOxhoPGIS7RZrvwIDuWjS6W/aIxvjp?=
 =?iso-8859-1?Q?iSVoQSLs4JpAHHmZTK2ARrgWYqhYHuCdHYP9q9MaJN2B8CluozwRR0Ixm4?=
 =?iso-8859-1?Q?z/t7V0Dwn6wCIizHQy0HIjxFnXQcsl3Puw3mjJcJ/JsaaQW4OjAkqXD7TV?=
 =?iso-8859-1?Q?re9HQ3k+6Q3mQ9K1PSfZAzzn4J0ouGbrOGnhZpkqLABL89slm0ZXSQ+9ae?=
 =?iso-8859-1?Q?mz9AjP631ulW7INRKDaH754WXsksSLbYty23LLklyQzm61QD/LMcM3tI2b?=
 =?iso-8859-1?Q?gGyofdUiy/UMVBQ1R28RmLYTr8PCzhmeSEuniGDXz8twxeFJH64oz+vYBZ?=
 =?iso-8859-1?Q?i0XlwiCGOV+ZWvTYd4+IYY6n0RoUhOi9GWU84MDQL7Y47wAc2GxRVGynH8?=
 =?iso-8859-1?Q?nIFR7TJ7PezUX3xNJTcriU6kB1ur97TZ/MwbcJsgzpj5fHly8TMvKWKsYn?=
 =?iso-8859-1?Q?2q9Yru+2EOB/waxoAeVc6wGhuu9eu+CbcyBHUbxEuL2M2jdLsMRBwXLDqy?=
 =?iso-8859-1?Q?dHFfvA+0JBNuOnOGramjmWiIaIJgZIBgHqbWuueqvJINTi2YQJJ0vDbxz7?=
 =?iso-8859-1?Q?vUtmh88MURD+5aw605ouDEdLp2sfvDpGQaIxx6cspeVjowykt790JrnoLs?=
 =?iso-8859-1?Q?Niz0YFivrruR+M4WxbJJUX4vFEX1vq/XqP1LkdMs2uaoBlpI9Yj+x21moy?=
 =?iso-8859-1?Q?LgGYqCN4aaHHIQt6iik605wnltU/BJbdlUTmH6z/cJ1Y0UC6AAWo8uydnF?=
 =?iso-8859-1?Q?tevTY0XdI2Qz3oezFNL0sJxsYVKCcfFRgdy7O4pfkZdl+k5rAqZsV9a6Fa?=
 =?iso-8859-1?Q?2apHjf1F/mw2JiIeRq2Pw2epzpDZHVZJArFgaZib7F5Lj2vQ9v1A0omA4K?=
 =?iso-8859-1?Q?uJdmJgLPwVxyuJNX+DfkTuwPUohd0bKQTWkecRlZbN7wO915FLcX6jP0oJ?=
 =?iso-8859-1?Q?p71K3/6uLx36iFOTS3ZJv9/6iCNOJN7GknY08c/9/YtfvV1vC01D4/vDRN?=
 =?iso-8859-1?Q?oqvVIjvHS8GiYm/yJCgoWE6IR3dzlnxfodw8R8nIcsltFxIoO3GyMfJSYA?=
 =?iso-8859-1?Q?7SsP91E+6n4VyDVLbE8jqkGCnpRznsfxMiBRG2Bgw9WRJ+ouxkdMF+yNmz?=
 =?iso-8859-1?Q?cIVU27kOJByv/aCotT76FawMqRYEr2woZkyylKMPMTlCG02BFVoAKMW1y/?=
 =?iso-8859-1?Q?o/Cwem5xPBWxQ/gTMUP3ywMW1Bibd5nDXMgjXw+5QqWfYxps2MNDn/rqFm?=
 =?iso-8859-1?Q?y/IQ8mGRdi1k/jr/knVmJ2wkJCAWU3Z+xbgr8gEqmCaPgaWGRISsP2w4LZ?=
 =?iso-8859-1?Q?p6hM2g+MqVfLDMLvnRHTGH5Bskivgd50SSv8tyg06Mq89FBbpP/vkRD/7w?=
 =?iso-8859-1?Q?633aVJ1KURZsgeTZuJihz0zAVoyk/UzJ64P+lgUAhAiTWZwDiOcpCwNjh8?=
 =?iso-8859-1?Q?IJ+1baXzvaYhRtLHAz/49r6+spYANkyu4zcadFW4AakuKh2etzWa5Jyfha?=
 =?iso-8859-1?Q?HIeWyDNka6cRQStsDxqSyFDeEkFCBCqh6iyE3YsZgpMwaFuvMDEswBjz3h?=
 =?iso-8859-1?Q?+p0uBDGtaVznGS9KeQfPr3RONcpOm0h1KpZM0INqH4jaWpisK92tDudcbw?=
 =?iso-8859-1?Q?0p9i6iUMVoLGnXf8RneNZffqhSvNUni1IW0A85gclc9y6x+8e5Wj3DMALj?=
 =?iso-8859-1?Q?oL4dJAXm42DaAQJd5n37EIGjA/nu+dVWMeyDhOPzo71fXAAr5Ge3U/ONL5?=
 =?iso-8859-1?Q?hS/rcLYB/NxVOFdlOLY1a2ZIya30vQjPRZPe7N/sx1tujzOGJwxhs6xfOj?=
 =?iso-8859-1?Q?IOYv7Q2f+eMZva2jwKS1V3V8pa4gX3Gi17gYVQ170nSQaNPXJ4fb?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 244f82a9-48be-4c78-fce8-08df65bac8bd
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:48:21.9284 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jLz+Xr/nkauy2C+jvTM4U0j46hsZ6b2e9ViLHVI/OpaIct9OTL9TZInAsIJ1Zv7B4y/E2A7/xvDPbVP14oOATL/8zq7KOanPBY9vyyArSHh5BZg/lcJ4yTCkopTQl0L7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16155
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 23, 2026 at 12:13:58PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm: renesas: rz-du: possible_clones includes cross-DU encoders
> --
> 
> commit a8bac43a653e5818c09845450083f41671cf9e7c
> Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> 
> drm: renesas: rz-du: Make the CRTC index relative to the DRM device
> 
> This commit adds an index field to struct rzg2l_du_device and uses it to
> offset CRTC bitmasks in rzg2l_du_vsps_init() and
> rzg2l_du_modeset_init_finish() for multi-DU DRM devices.
> 
> > diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > index 67690a5926d81..ab99c17edf58c 100644
> > --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> > +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> 
> [ ... ]
> 
> > @@ -481,7 +481,7 @@ int rzg2l_du_modeset_init_finish(struct drm_device *dev)
> >  		const struct rzg2l_du_output_routing *route =
> >  			&rcdu->info->routes[renc->output];
> >  
> > -		encoder->possible_crtcs = route->possible_outputs;
> > +		encoder->possible_crtcs = route->possible_outputs << rcdu->index;
> >  		encoder->possible_clones = (1 << num_encoders) - 1;
> >  	}
> 
> [Severity: Low]
> Should encoder->possible_clones also be restricted to encoders that share a
> CRTC?
> 
> Once multiple DU instances share one DRM device (such as RZ/G3E later in
> this series, where LVDS0 uses CRTC 0 and DPAD0 uses CRTC 1), setting
> possible_clones to (1 << num_encoders) - 1 advertises encoders with
> disjoint possible_crtcs masks as possible clones via drm_mode_getencoder().
> Atomic modeset still rejects invalid cross-CRTC bindings with -EINVAL, but
> the reported bitmask violates the struct drm_encoder.possible_clones
> contract and makes the adjacent comment inaccurate.
> 
> Computing possible_clones in a second pass, setting bits only for encoders
> whose possible_crtcs intersects the encoder's own, would keep the mask
> accurate for multi-DU devices while leaving single-DU behavior unchanged.

Same here. Already discussed in v11 please check [1]

[1] https://lore.kernel.org/all/ayVdvlp-fup6_v1L@tom-desktop/

Thanks, Tommaso

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com?part=7
