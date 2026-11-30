Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A52E606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ph65d8U7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8CFD10EF8A;
	Mon, 30 Nov 2026 12:34:23 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010027.outbound.protection.outlook.com [52.101.228.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F164210EF8A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 12:34:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hwVH7AridAC0HrSYY3j/fIGO/bKNeej5+Wjsg93k6AwwPOOEtjVE6BsU4F4xmy7rf/zdeANv+GGRhsp/pPBMr4wyht9Y15FFjC3NNecs9Xs+87XvR/K1tmzswWJTwO+KwrmiE8F/LYdYewdMJ4gjJkjvIg5pceVjvqdg+F2fKGvmxpxriU5b/w/n4S0cDpkVijKsISdZP92jSXYYKuXoQIgCQh5VmmvANwFVsngE4NZu5LqVTw4ylsD/KPkiNZlUvDxSx1I9XgDp9lu1Aenx1h8RU3oB/xXkL316mggrjGtIeTVNktQorI9Don7fWnRTX8CcGAJcJ+GNROeFTaKgaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mi8VKIe4WStZtSub1bnoSpzLjL7EMeYbLBlqAYpYtHg=;
 b=FVPiIXby5LoaoDkjlE5JNmcLOm/+WBMu5DbclgBX95FKGiTkvM8DDT974j5ZW0dZtaA5kgtRh/xhrHQ484VnlfwIFrt47zzZta+vt3SBq/QEquCbKGYbDKg7jWPhcoNwILqxKC/9lfA+MarcufpBwLySwHdqsNI4gGYMS/MQC34IGz7r65r1/Xm2aavcCsjz7FrT88nlV4GklwEr00/Hcck39I6HN9VrleXHsUUKDR3cZgahGgGP/YWPKI1xYWX+gX0fDIkO/1S7XolwPzfKhYBAxd/dJwJztbizPPWwjnDxv3AjIZ1BWJ3drNrs23ZdavwLlhCxKhj7YRwTEVXacQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mi8VKIe4WStZtSub1bnoSpzLjL7EMeYbLBlqAYpYtHg=;
 b=ph65d8U7zsMJA+XPiePjm2z5a58ctYlL/Pw+wN4/On5wdU3aLw3L9pPMj6H8F+b86YJfua6etcgflkb1KROTsun2Tjl9M6yCEu+vphD5naVSJSIXIpQId1SVqSb7br1P2e6Gg0S88IlnwmjKWhB0phbqGuLG78zIZ4+nFRtsGe4=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TY6PR01MB17547.jpnprd01.prod.outlook.com (2603:1096:405:346::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:34:12 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:34:11 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: "phucduc.bui@gmail.com" <phucduc.bui@gmail.com>, "laurent.pinchart"
 <laurent.pinchart@ideasonboard.com>, Geert Uytterhoeven
 <geert+renesas@glider.be>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>
CC: Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann
 <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v4] drm: shmobile: Fix white screen after resume when LCDC
 is stopped
Thread-Topic: [PATCH v4] drm: shmobile: Fix white screen after resume when
 LCDC is stopped
Thread-Index: AQHdDfRzwMbKhIEuxkWYHCaY+WuqnLdHch6w
Date: Mon, 30 Nov 2026 12:34:11 +0000
Message-ID: <TYYPR01MB66037C880744AAB6F6EA875A864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20260707093004.987846-1-phucduc.bui@gmail.com>
In-Reply-To: <20260707093004.987846-1-phucduc.bui@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TY6PR01MB17547:EE_
x-ms-office365-filtering-correlation-id: 63b131a3-a563-4669-0444-08df4ede3cca
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|7416014|376014|6133799003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: S+jlqYfb/W3kmsvd+B/FkZi5kWEmBrpcDsjQs+OOFfq2nFYruMXuXe3BmmRNQKLG1aKzH1GA1hcee4AGNgz9KR1JwazT0sGUrLPaiI11Wh/gFsQHkCXEFONhhT/8K8NKOPbktazV+Npwhb1FuAuxTcStav1HiDHvyuKWNvx1PYeSeijA7ZA0SyXlfVudAwAnwE3tOJ0YaUNJuuDTGImql3YRHnfpyVODj6twJp+VoKXjSnDy6h9v316IIvFYxcJZAJP/i1okQYgHP1TmhZAywekG9jDd35Ik5hrivqnvi2mZJcQ+LUgyJqxB2DenzLp/g5PNYIT1ujypAOXc2QeLjht2eTUq2/Y2GR2BU2XczFoC+Oc/RGsj+lMXFMVyBTSIOeR8KQNs3RbBTLZcgmz5Qp1fp1RBvd2xOrOqZsK5afqc+2mNZhLsowDBbgbdB1wlQhHiuOP1YLIk2hF+q1qdDW1f+Lpdbx7a6Yy//woyyJkU/lowdIYZY+djgbUw2R53nd2DPKjc+iO5kXvTFMAjKMq9tGk49jLVSjyR6Z12W+WfGyvLwgC1Ix8YSB0UhKt47SXfha08l4RLmHrHjBKuqN9PTn9Unrii6niiMohidDx3NJvYIkHZeJoJ99Bh/BZ1f0HBFo2LsCS5kNf9R8HiA+z8tU7u9AiR5pMFQKwSlqSzsFEE4GJa+pOe0Id5HD8iKQmJ6fh2SlVnzU1asK48GnJ2mOZIb3yzfbNycS+NAtc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(6133799003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?fkq14+C3Xtnngvo/S0pT8L754d2bNzN0k7ClLqSq1+WnglYVoVsz/JeLZweN?=
 =?us-ascii?Q?oqJ68A2h7eUjLyqDqyafwtBpzVp5pQ+r8EF4fNSMDR6ixbg0E6mEX5hpdfQG?=
 =?us-ascii?Q?hvxP6j2yjC1YwxV2xrCuP7aeH8SIgNMoQhQMHgmdNnlIcsildEexjhhQCSnU?=
 =?us-ascii?Q?ve7/kNv/2sTeTqpb5S9wryT8nGokk6kekq78Qyhf6CVqGXDeL4icbJb5wJhL?=
 =?us-ascii?Q?aMUy+vq5OcJjwnRhQwApCllZ9imsIxoinbtteooM9++igOuLwgYpd0kArLFq?=
 =?us-ascii?Q?sGdVcMkL88tWQtIOg6RbOROGw/jzue/j5+xggc/L5YrXOLK+gFwHWzJKKVxF?=
 =?us-ascii?Q?HyD39J4gHCCI8VXh221izJW5eLYXj03y1xtGeAir/p/AzhICo3nrx5n+K0BR?=
 =?us-ascii?Q?wnTsAjKDhVxAXH/Q5HoI8axKX8BGmFFWJDWKOFAVEcAVzUnd1QpebtaTsMtn?=
 =?us-ascii?Q?DHDYTSlkGwTI5LGwpnyGCGCzP0pwuCsQp65q3BpdIwVPl8k3nrVSVP3CQFJ5?=
 =?us-ascii?Q?pdBfdMIQLc6znp8eC1XQ18ybaVGwcZ/EKhNum6C7J++/p2druZvSE2O4QoG4?=
 =?us-ascii?Q?zEWGAFNX45UEANrwu6FtvJboy3Twfz92x1GedQux9o28kyq0ilASMbGvAFZk?=
 =?us-ascii?Q?j8ccDOEBvMU/1+VU20P4NsJCBIb67BYLJA3n1FeCLSBn4pH/VNq76HCcTpp1?=
 =?us-ascii?Q?Iv8DxrscfHjHJ5uLcd+5dWJhcSfCCaPfuPrH3NNYpijeyIyqDvetAQU1e6m5?=
 =?us-ascii?Q?pKtN4lrrxCFayNn7yjt8RCTDzTRt1KusAeipfr1ZoEuo7uUV0D8cFIC+mYXC?=
 =?us-ascii?Q?BH+pus/GmwdZyiLYasiCd3NL2jlOU/qG2O+YbQ/VpVWFTftjTmUspCVS3OYY?=
 =?us-ascii?Q?JbwjSY+FX9ZpfLzXZmtpmpGttZ9kqdh6r++L7FimU97ZmE6lbKMfq2Fx++Ae?=
 =?us-ascii?Q?fO5vt3lYtQmXxt6XRZY3MyHXkn2CvuCEKgNjDJ3G46ISjKqHX4o4YPRGhXJE?=
 =?us-ascii?Q?jz68nwnvZ5j4z7L499Ku9CSE5u9HLJ6QqaLhWj/bneWWomTTNRWHsEju5IEw?=
 =?us-ascii?Q?rqidsPONoA5ceSqMZ8cUayTq1VtYnIagW4RPi9sQl1tP6kXqcYlj9U0SvVwK?=
 =?us-ascii?Q?X2oN6VgZC9ntHitilckipE6g7QwicAnS+I+Vl7BAkL5U4t46xOAjuKLItGK4?=
 =?us-ascii?Q?nzVwFMak9NSymleImcP+NAFfiKtlsUDCatGGxDrrdCb4EVGCHhflUuWQ+2WA?=
 =?us-ascii?Q?gYEmU3YpVigajxjhP+GMUe4vaoji24vBzX9cwgAPnweOti0VH6dhMuLRPEmr?=
 =?us-ascii?Q?fJgOkhPkc1zc/uJLJQQUarmmuETMxvJ5BLFe7xeCNDw31PqVmD6djVWkcefD?=
 =?us-ascii?Q?4GW0AsJd/BzFYaUXC2kBTysDkj1Ecf4oYiksWC7Bz255E5f5J2JpwrPN6OBp?=
 =?us-ascii?Q?6kGHdnZUjKawu4U/OdnKFijWJ7nhvZv3ZfO6NXnOfkjAiG+7pjQI3zs1QjIb?=
 =?us-ascii?Q?nK97gwwZJYfjJsbVxw0UfCOQkE4JPvgqjtm3WBobemr8dkEfkJVIUdGOmrG/?=
 =?us-ascii?Q?48fEEjSPaYH+x+yN+nKw1tiv78KVcUm54pEJBNxpC4wpCCuUDnKqR7FAEsyx?=
 =?us-ascii?Q?SHp16Bt7VH7Qhgyx0d/v7xjwDUmVqtG7/TgReC47ude5IFr6S4mTMdl77yZA?=
 =?us-ascii?Q?1MlPW3PXJVWWeBoA5Eau+cHmrXQV+sQEZ7S9FjczKiuh9qXaZFuSaAw7Hbmg?=
 =?us-ascii?Q?cIdPC1bTfA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63b131a3-a563-4669-0444-08df4ede3cca
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 12:34:11.9223 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fMtN/t6eG0cimlFOpipnx8WqdNUQ9OPpRBivSPrchpvNBgKuWCGZ31bqgbX6e1vXhmwTiyGAiUIwQ263Nvbj6RidZxUSiUoaTtvjereD6PA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY6PR01MB17547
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi All,

> -----Original Message-----
> From: phucduc.bui@gmail.com <phucduc.bui@gmail.com>
> Sent: 07 July 2026 10:30
> Subject: [PATCH v4] drm: shmobile: Fix white screen after resume when LCD=
C is stopped
>=20
> From: bui duc phuc <phucduc.bui@gmail.com>
>=20
> The LCDC on R8A7740 may show a completely white screen after resuming fro=
m suspend (s2idle or s2ram).
>=20
> After resume, both Set A and Set B registers are reset to 0. As the Frame=
 End interrupt is not
> generated while the controller is stopped (DO=3D0), the hardware register=
 switching mechanism is not
> triggered.
> Consequently, Set A remains at 0x00000000 even though a valid Start Addre=
ss is written to Set B,
> resulting in a white screen.
>=20
> This is a timing-dependent race condition. In some configurations, debug =
options slow down the resume
> path enough for a Frame End interrupt to occur, which can mask the issue.
>=20
> Fix this by priming both register sets with the Start Address while the c=
ontroller is stopped,
> ensuring a valid base address is available immediately after resume.
>=20
> Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
> ---
>=20
> Note:
> It was originally posted in March and has already received both Reviewed-=
by and Tested-by tags. I'm
> resending it to bring it back to attention in case it was overlooked.
>=20
> Changes in v4:
>  - No functional changes.
>  - Resend.

Applied to next.

Cheers,
Biju
