Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F210A606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=HX7kvUk6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6133C10F659;
	Mon, 21 Dec 2026 13:53:38 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010024.outbound.protection.outlook.com [52.101.228.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB4DC10F64E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:53:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ISVXmev1YMouiEweah4WaYk258Mz0J+wq+v49pW2NktHHOLhpsvr+/foaQWr8rN9BtTZxnXSANiXSwR6kdX30/vmnPd1fBdDjT1Ptc8AJVDnxnqYgSWAFv0I8m0urJB3MdKggylBaaD5uDKaoKo5nijY81cfbEs441+MaGdYH/U+1GHLCKl8+9Tdh3zZYXt/J57136028ELtGUwC0Ih8ViaO+K+y8LfOOZJ6YLsEgfUj3meAnMgNsG7LXUnjzUcSPEnz9PnSOZb4jDVzJiGcMyzqlT1+Pq/jXEJPYqoEWzHNBJr1K3hu5ah+KIxfwyhjaVcyau8ybKRCNw8dbOrlug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C066Va50K6hFYMg/I3bXHKfiUN233YYsqn6RQPrpLq4=;
 b=Wjm7qCI5+X6X55kdUrZMd+4YBtZ2BdsETh9mEFmhxi2F5xIJWNG1sPpCu5n5VvMJtsBpEht4CmJvUKfCwWWCTb9F6t2lCmJfadWnoZOqlXLzr9Yrax7ML0nYUFcu19fyqEun3FchSc7YZKNcJ+P1yaY+pJNsoEpsyDLe6BXnp9hO4TRbFVwT/FMbvDAa3MUETaek69Cdiumi1MdU9IpwlZfZWl8fVYYYAFdWQ5UgadMlb4/7lOgZeRnGpa+wUxemMv0tOOcqoR3zRhEAm9UoEtjE4FKyYfltdZFwUp4w8nXWGS6dXjZwsw4kbrYk27h7BVVVLqc8SBoBk1F2rPZaMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C066Va50K6hFYMg/I3bXHKfiUN233YYsqn6RQPrpLq4=;
 b=HX7kvUk6krAOX9cGXgxpFMP437P81d0xqShb81BaYpkfZYmCTECgrdD0A1ZyXVmnR3OL2eQ1VEEr9jQPs/d3+vrXZbDVQYdB+tpjuiGnx34iC7fX/YaZfIDwjlbovV3F8q/ARKiFjG7Aa/7cSQuYOCt0v8FhGJnVjd59V1xQXbI=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYWPR01MB11272.jpnprd01.prod.outlook.com (2603:1096:400:3f6::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:53:17 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:53:17 +0000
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
Subject: RE: [PATCH v11 05/13] drm: renesas: rz-du: Reference the DRM device
 by pointer
Thread-Topic: [PATCH v11 05/13] drm: renesas: rz-du: Reference the DRM device
 by pointer
Thread-Index: AQHdjuNpLfmF8Br02ky7KYkv1vgdhbdnh1fA
Date: Mon, 21 Dec 2026 13:53:07 +0000
Message-ID: <TYYPR01MB6603DB352E9063770458C71C86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <1b78b2c14e9792ae73a9605296e77629764e16b5.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To: <1b78b2c14e9792ae73a9605296e77629764e16b5.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYWPR01MB11272:EE_
x-ms-office365-filtering-correlation-id: a2d3d762-bbcd-49d6-7cd2-08df5f69c3f9
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|38070700021|10067099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: 793+aQ5DnWnvZdPul5HRMez7GZDHDtxBplwnehcJjrK2S+e+GISKCMfagYyvm/h/nCHmkVtP7aVT65ig7DLMgDD6GttQFB4G9C85XHlJHklJgvcTOdFNwdLdrDb4NHqSHNSsEXkL3PI42d0rqzf0mreZEIeOp3ybHpF6/9rqlbt77wgAeqD2Ft7gEYKSx/n7Nv0Oa7cIZLG9fhNJCddjgsglaTABD1U9MH/W+2RGPdjjWJRoQxiWI0CQVPYRpT9HAsbgC1RFQjqqAld83DEU1cZ/YOufTjiooJhFgbJAeN6pq20FffqAcbxUxznc2DHBKzwS3R73sfzfLWGShgnRzl62RBpSaAyxMJ22VvcoXgI/HVj+9+bTKrKCQlSG9S9UKzam6h98evAZMWDW0veE2XFrDnJfVjzYW6tco2bnT4CKBQS5IFA5vhUo6SN4blYf7CVzhy23Fky95Dqw/F01h3yTsrs1R5zrRVFvlKeTdVJnuVlnbJkBqsjkA5l/EXcDH/2t3SmRWZ7ndM7k3CYuD42Y245ixYbJ6Qmka8zQEyt+cCl1IuUnS8K2vXEAWkukP4AxSEzG3vV8pILHA/ZatxIXK7ELc3e09om7/KyxsdblHJXrdkhDsjqkwQigCZCh6Ajf3QWlvnl+81k9/ji3kuT7WvnAPeHdFTpfPkGN28VPp+LvuwwyjFFhmkQVb8QDwYvbUo8D8wJPltwcaEnofUAXHgvduijtkKt/nb4zbRo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?/Md7eKeqpmuxjbNvAVgqZwWfxmNdEYF0aG6XzcCTzc7rIGPr09FLV7tYjg9w?=
 =?us-ascii?Q?iq+qLCQBZH3O2pn3jrg4dyJ1jpgTiQfyTGtDtWQbAv2cNH7hLTyxwh09tcmn?=
 =?us-ascii?Q?v+AwXqjR72qdp67HQ1RlEENE/IEoSOnjNKT9sVbGntU778bzM24IwMZwd82z?=
 =?us-ascii?Q?kC08TFFop6z0ykPZbmxRk3WuUyQViByMB8/51eK//x4wlAyEUTER+PEGFHVH?=
 =?us-ascii?Q?7CXki/YD9GTIpyoVBtMJdHTU4ay//8/8JCU8fBVxPVwcRHdTBGbzlU6It90w?=
 =?us-ascii?Q?jVwYlUaDXAyD0yP0+LPJVRKp9cNpNdvs0yWIbduE4z5oHIas5dOuaX4s3wS9?=
 =?us-ascii?Q?EAZOAlRKBVrSKiwKI6v4VYXYYCRm8mX436/utk34EdqlOeYg7A5WPWz7kwOB?=
 =?us-ascii?Q?l5UiNntj63Qse4+vAl4N6Jyxr849G/NWPOEFS50jhuzYrXYkwDASd9v+jM+X?=
 =?us-ascii?Q?/i2RStfn4lx1AB9RvOH+ZmVY1FrBAoJ9kIow9OvqFhhmnIaNGNr8qRFtBdyn?=
 =?us-ascii?Q?apT1apOOI6B51CgkoT9Qw7y530EsVN977o425MWUJxvF512r+mA39u4cvYTJ?=
 =?us-ascii?Q?rEHswbIgkcTuL+0p/cXsA4a3ZSIuG/9sorAq13hB7kkuD0A//ApIp+99Tzx8?=
 =?us-ascii?Q?sbgMLkC6wLFLBoOXv604dlJlvO1kzc3gNTMHbmfHAUDQdRp0VxjNVDXguy4p?=
 =?us-ascii?Q?lBumqALt3GiZW0SUw0G1LTNMGtuHHfXOCIL/sINXaFYxyciRcTqXgbxzTQMp?=
 =?us-ascii?Q?kkYb3ArBTZWYCVNRdvtY8yPQCEZPnvAD0QFfHM6ZU5JD3sON0SrOqFTvhddG?=
 =?us-ascii?Q?xU4okAmjDL/wAhfY1OGvXp7Tt0j31a8nn8X/U6xnktIO+VQU22Cvf0+wkrFT?=
 =?us-ascii?Q?rfbberfbZxLeHZ5xflEudEHEj92gfNU3UOoRY4F4fOX7L4TMgn08IIZ7QDHq?=
 =?us-ascii?Q?Y6xOaTi1W3z4XsD58mXHibhVjSut7BW0t0rYMqIPtFr9u5GsLfjZ9e+MOuG/?=
 =?us-ascii?Q?gRkuraDdEVayRfOVwJPmB4EI4V3Eh3vU0LAdZgY6Mw938gH9ujdWWRcx3xo+?=
 =?us-ascii?Q?UOZts0GEMDt8nGyZ9HkyYfq4a7X0BV79hNBbdaZwj+KaMTSCHfaDlgqoixfb?=
 =?us-ascii?Q?nYTnMFHZzlQ0xtgxnp8wdFgkD3e4wot34BtvaXf1WnPrl8KY+ndhpoqQVlSw?=
 =?us-ascii?Q?wSYA3eRMZQkYO4TA7z94xCnjx2MdWP/stumHuQytNLbJFAurffdakQ2WkRtp?=
 =?us-ascii?Q?nEf/cZJaJaCiQArafMG3BYhVA5J5PAnsyWEDnenp+w2dnM+qesBQUdE9w6gN?=
 =?us-ascii?Q?nPAjcV1kG+L760PpVZ3eUU7BODayatW3mR3sxxxj/EXSwtgEtFk+tuQy0xbc?=
 =?us-ascii?Q?C60Zs7VLrrONJuI8opWkXAhBvx6cuqXMnkhw0otoS4nvYJRt/03RIM9lPgMH?=
 =?us-ascii?Q?TA+0zLcv42SBVXAaXRnXgRqtpuJ0yOwk0wSPtY50hUxEVBj08reuWhdvLzDz?=
 =?us-ascii?Q?EwwqRUXjU+QzzlQFYCMQtjfpitUgwNFTjSm/JboCKzCvqwmCTUgtZjITp+zo?=
 =?us-ascii?Q?6H95+G6+ubeoYkuoBsuaxzZL+xkxb/Sr+dToJ9ik0TvwfWbKw9L0gpqVqsYY?=
 =?us-ascii?Q?74noCJccyOYMCGdi3eZfoySAt3KM4lut5B+nBJUM4jKLVkewj2Ar7IKDnPpS?=
 =?us-ascii?Q?5+N1liXBKNuLtq14XX00ygtQRaUroEoMlRsLJF+DeH06SpOa6MS46OYNMJ6t?=
 =?us-ascii?Q?p+Qo1a09WQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2d3d762-bbcd-49d6-7cd2-08df5f69c3f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 13:53:07.5255 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DjCT3YPs0P0u5xjijzSLwlbdZ5r8c7mlysPe3I0eAkA6/XBxWESF5EkCmoAVsFKGUDvgIFV/3SAhED0vE5Hdybx6lgXe42JCA1bpZL1SUeQ=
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
> Subject: [PATCH v11 05/13] drm: renesas: rz-du: Reference the DRM device =
by pointer
>=20
> struct rzg2l_du_device embeds the DRM device, which makes a DU instance a=
nd the DRM device one
> and the same. RZ/G3E has two instances that have to share a single DRM de=
vice.
>=20
> In preparation of supporting it, reference the DRM device by pointer and =
give it a container of
> its own. The instance is allocated with the DRM device rather than with t=
he platform device, as
> the CRTC and VSP cleanup handlers point into it and run once the DRM devi=
ce is released.
>=20
> No functional change intended.
>=20
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
