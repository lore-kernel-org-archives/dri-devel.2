Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57486606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=HR8fxhTH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61FBE10F65C;
	Mon, 21 Dec 2026 13:56:48 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010066.outbound.protection.outlook.com [52.101.228.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B274710F65C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:56:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qDBJTHRb0lJZ7pjo57fIcDfMOJwaQCPlMtgxh0E/xdlw4cEaodw7M1r+lTyF7mHE5KovAIHYNI4581tG6Oc8k6phIqx5l9LbExE3bywK3i1junv9B3aR3RrKYYje7TKnyAUxnZiJOuEI6W7+dJli934RZ6hgLwp65RbN6eXjeiai0u/V3Divucwn81uuNHVe1TvzMAdkT2EpIIhRMn2ylC14xQ+bvXvgBu8N7AepBf7lf17lHSYfdBch/HZ88E2eJT6WHgMY19StSc8CpU5T2ruowZC4c3jH6Wc467lxfEO6WEHYnXB44tXk+YmWVHF89J9k5zFTW4qiEuY6HxgRJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AiIRXoJSF2JnWYmE3tcM0XhubT7uRZzk6WJCgqSl1+o=;
 b=lHSXNZSzP4uYXWE2zGF4gAOfdcSEK7x8qf/TBA1uTuy0r0FjboNPjilx6UXQVrLy9LZfJSz47eBUkr8DLlJ12FfVFO49tNdU1OG/rijR16JVGki1tbtulgLz7HzuiA+G+juvr/5Cqezhl7/4J+hVJnoPjYV2tLmVg95KvEDymRMeRc6luMlCugsDDTv8gBI3FAuoonyAzc8XC7iCwqKqEsyT+D8FXh5b+tjaAk1iG4qZeATxl6vNzxzXK0nwNKJqLAaep+bJut9FR5apSiqsMdJtF936XMOlwQpZiZjzCFfSl0dRESzYoVK33KP1qqOZCNu9Lnj5TQZucOYsIb0PIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AiIRXoJSF2JnWYmE3tcM0XhubT7uRZzk6WJCgqSl1+o=;
 b=HR8fxhTHgz4+wDAzSWa9K7EyAlgPCybMo/5K3N4YobuhYCOBdsK+PlxRVRm2YmMvu48fHygVqW8cMz8gPRJ8jWZVaDIW7bSLJBiPIkPbfUjgiU5v78V+9IpEz6Z+o/aKg/24ypLFS7UrSmxQCW9ykDFOvH76gDvojwwxoCVIyEM=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYWPR01MB11272.jpnprd01.prod.outlook.com (2603:1096:400:3f6::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:56:39 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:56:39 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, Tommaso Merciai
 <tomm.merciai@gmail.com>, Prabhakar Mahadev Lad
 <prabhakar.mahadev-lad.rj@bp.renesas.com>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, geert renesas <geert+renesas@glider.be>, "magnus.damm"
 <magnus.damm@gmail.com>, Laurent Pinchart
 <laurent.pinchart+renesas@ideasonboard.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v11 07/13] drm: renesas: rz-du: Make the CRTC index
 relative to the DRM device
Thread-Topic: [PATCH v11 07/13] drm: renesas: rz-du: Make the CRTC index
 relative to the DRM device
Thread-Index: AQHdjuNvzaw99t3xIky7Zhoq33T5w7dniFaA
Date: Mon, 21 Dec 2026 13:56:39 +0000
Message-ID: <TYYPR01MB660339A24C8ACCD60B0E288786592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <73bd28c65b408c1cd1c4b0fcfebaf0a9f42bc339.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To: <73bd28c65b408c1cd1c4b0fcfebaf0a9f42bc339.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYWPR01MB11272:EE_
x-ms-office365-filtering-correlation-id: e8523254-d734-4e29-3350-08df5f6a3ca8
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|38070700021|261102123227099003|10067099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261026140227099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: cQq86eARnXtTut8rzVrjxpubsWDxZJDLJwsOp25u3LazWJ5mBmRIGvuOtpw2yqDjtCTUcEFaCrZxMopS5EohFJRdYiOzFKcBByVR3gjjLmg5reipoJ5q3bMpAiqT0WXb9YushnvSertiWx2xwhQ4YSqy+tNiBgku2k5bxG4XM3DW7bCtLchJVdbNnUMRtpc2jIRWBEkH55PTJknUAE8p8l4XgKZvmNgkMJzyaC7ujsTrIP84nhq+35ZiqRmjWDMlk7nTaZhKpdf8IW93rN3gWo4c9URaLQnJNUoEsNfHOSE/1CpovWw1//o5x0zwquKV68R/tifOYyWC6puNY9W8Mve8xdJkrbe7bCK4XnHTMKmlrVW6y/6nEH94dX/6Ff05blC9Hyva6IlDjbg8m0m6kKJ4Sp6GHg4HhvAqK42NZBy9QlJTalnGJk+FJ8+3bKR4kBm2DR2ae/KA2WvOM1WbLLIlB95qSaUs1w1T9qYxtE1qQjh82Df6tAa8FhPsjDSIOxhdw0E637E/lVuWYQicN+I5a1ayYifVXkMgpCeu9BigDprZx0xmtel53I0XdQ3Nh7/+S/uS/35QxsVKvzGwhRhONXCHHAZHpvlTgxxsZvcTM+LaXxXxp9V8qo3EvUw0yu7Ft2O6Y4XfVDqzk6HDui8J/CFWRT54rBCtVPd7qC8OGzFo2MRerGH8oOOQnsoDKCim+Gmsbb+kHftPE9JYEw==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(261102123227099003)(10067099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?U3uGTcOLKtmlaCIue4suEqwILEGgl8h9nj4TwsNuGyIHPuwRLPM7MqP3Nz6N?=
 =?us-ascii?Q?fK9D9AXj7XCHfcCwmRB7Km5VlUE2+VtN/yvdHaYkiP+95iwGYCx5Mq4B5yis?=
 =?us-ascii?Q?3lrAAuwtnENWizyYNpuiQEYnTi+/e6MuvDMiVsrQMg5HP5jvh99P6RiEcEIS?=
 =?us-ascii?Q?02KTK1cvlaa9dI41BmOYbaSTAB2nU7ue4SGZSAGmmvf45RH2rY6qRwTnIFUw?=
 =?us-ascii?Q?b/AQSNa7P+i23tcfiDsf03VxCA4PKNx6PhrqRJMDdmpar5jmptN0gjvlgpEe?=
 =?us-ascii?Q?7H0KjRrK/aNUC7s3VfT8G5ObsCyjAjyqc6PrRbYFK028+stBGVPfyzA+Wyny?=
 =?us-ascii?Q?QvCibowsuJgBk9SIlIVeQidVDgxYjCEzSxMf912/WcyPXZTsEamwRfjfQoKB?=
 =?us-ascii?Q?9ivrMp31Ocmq7t2J/rPMtpt1fnpGiRC5cawp0HGbyWlyEYhHc66uSPPcz/VE?=
 =?us-ascii?Q?8xTplu7kthP8GmYfX5+yewHg7Zqmdlfq3OCJJCHOuy7W0Zf/VjCc4zpYaySO?=
 =?us-ascii?Q?GinTi+3nRsZdhjTmQiLhb8E5rKQUJM+qOnO6LGV3lI4CaVgRiMy7E6+91Q/r?=
 =?us-ascii?Q?TPu1OIjVyHj4sBg26HdcZV7W8CoGtRSKJ9Jdv+OKdzszjHTPdL4FNNwZ1E2U?=
 =?us-ascii?Q?7ntFgYY0ZNA1KWY/S6PDO3OnPo5bYXN5tS8HCfAaax3MwnkWu7uu+tjLfWXv?=
 =?us-ascii?Q?7fvEDH0pAk94pAu+yVdGL9eTXh4NqLprqjcz3VoOkGITDFt9WTUBncU1C14F?=
 =?us-ascii?Q?Achfjr2ID0ws0APShasnrLFwGI1CNAbTqSteYaMqGELHc8UGHy5tS6C36slQ?=
 =?us-ascii?Q?uS1Rj54CM9A2OZTMQOCiRCrQlBcH3U5hgSlqioaHWBttzwWEAmsPE3OD/WCw?=
 =?us-ascii?Q?ennr/on3NJRUjnTxIUDQUs/19XnNWSOrNCTKk61KwazBf6TwCVYZQ10oFdxn?=
 =?us-ascii?Q?3unllRZUgl8La3Jy9ollRfO3gLxNtNauIFnyeJDugfqIJVJXh473tHIjO6K8?=
 =?us-ascii?Q?zTefJvXrUiZRx/O6q2LYNwS8J92CNkUDzyO9gT8voNaHpE/+v3nUO5xO0OUl?=
 =?us-ascii?Q?edWQl7orinDsda7MdGNaZjlKOl+5cbbtNZBiMlbqeur54rnWNLj+jqUJuPJZ?=
 =?us-ascii?Q?B+flIFEd8clPbGcHdZuPi3x8yg80ZiWehNjW0qqDKb4jXOA2JLyhlXILAyYS?=
 =?us-ascii?Q?oDLiMDDC5JH9IatJe+LFnsQJUqDi0rgv+aP71n4gTgcUzd/SVpijg+K2l6dO?=
 =?us-ascii?Q?yI+8PjFkn+URUJkv1SGmFTe+zo/5CQg3CC55gmBx0JfEKHCzXEWKHKID2erd?=
 =?us-ascii?Q?QRrGfQWx303+AQmCC1r18aNjUGe0hNUc+bVlTVjFMF5xh+HdXOcp1+ErtJjI?=
 =?us-ascii?Q?wOQzGZJSs29X/XMCyjiTXoY6BEKFmWz0A8nnCSB8IAxCWyk0XkSB0Xs1v+7P?=
 =?us-ascii?Q?0NWXbFlVA9wKAQiBKGY8xDChaYyzC4u5mRKbF9ocuQalz8xeDiUxm5iT0hEe?=
 =?us-ascii?Q?s2Aq5VY67L4Rehu0JSPtjVkGU0n7jKAqY+614k67TkvBMgbf1cGKiORcCGGh?=
 =?us-ascii?Q?h3JmmyrXt9+ES12oHF6VmfRYWEw9dU5QDh8woArkHI01yjdZRk2X6tVcc1ut?=
 =?us-ascii?Q?BmtKPPqu5bss/glsacnvsSZJj3e2kRmtbRRenh1gX5HZ6+s+NUEB7mJQ6FaT?=
 =?us-ascii?Q?LJwLXER5scpYCEPPtPFR/2yF9mHc3BKOGp2kTgoCTLv/tOGYnrOBnRztUIAR?=
 =?us-ascii?Q?b5NswW1M+Q=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8523254-d734-4e29-3350-08df5f6a3ca8
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 13:56:39.8713 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XSj5tMNRjinC/RiL5/ZGl05I6CSLG1rMIrpW6pYxcVF6vbUisf4vqQTftpYufEdwIpUxNfGNy1eKoT22Wf365gZYq/R2WWKCVH0F95Wp9FQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB11272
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> Sent: 18 December 2026 11:30
> Subject: [PATCH v11 07/13] drm: renesas: rz-du: Make the CRTC index relat=
ive to the DRM device
>=20
> The possible_crtcs masks of planes and encoders hold CRTC indices within =
the DRM device, but
> rzg2l_du_vsps_init() and
> rzg2l_du_modeset_init_finish() build them from the index of the CRTC with=
in the DU instance. The
> two only match while an instance owns the whole DRM device.
>=20
> In preparation for supporting RZ/G3E, where two instances share one, reco=
rd in each instance the
> index of its first CRTC and offset the masks by it. The index is zero for=
 instances that own
> their DRM device, so their masks are unchanged.
>=20
> No functional change intended.
>=20
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
