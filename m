Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F87F606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=ZsrG/sDp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE96710F655;
	Mon, 21 Dec 2026 13:53:29 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010024.outbound.protection.outlook.com [52.101.228.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADA2110F64E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:53:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJY4fla/trpv2eyWy5MLOwkcqcfEl7DgjAevcNuHbRJILLCYgICvkdbFwWHPtQfs/vqAolS+P9mTSAKYZmuO42s5nXH1J6t5ZkbMKsI5bDNyc+CPlyUcpjRXI9DNJOg02EdOb2Tu50CVQTlXkTusTsBVLaDkirbNnb3dAQT4fDwJYIrBxPuuVZkn+20wPSoqFbXhlSz0SrW1rBye5WsDQ+kzU3t8D9oyM3XH+eChMFzUrGFcdiwFdZsrdvLWJif+Z5xLqhAIH1n6o8+dSlTbi+FJODfi9DnMmS53gAI5sISaBEIuQV0Hvtnip5xw4V6UIW6cCF5K4nQK52zLPunOvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dFxsl9Y4E5ZCm1QY/zgT7Swyx5ZA4Or4qXPxlv9rV2Y=;
 b=sBg4QARCTYRPDUrKL8n9vARDdJ+TTuyu3Ok08jqkGZ1TLAaK3YEw7X/IEi24ghIGaZAAJIbQv9gzXGXXpy5L73ENamzdUmoWxnq0uTvyZQ5KXNG964CerS9l7VPVh+gXEHso+AmtU8RnR3ds/bkYVojjO2d4bi4+trz9o2Klla4EWIODs6cni0pHXnYJgY0pp8AcxLnFpshpn1SfGU0y+l2NuNIdEZsfTcb5UmK/GjBozdCD3ywxD/mOZEdUv/SCbCOjMV0asCisGIexeSUvaiJ+Ty3gGWGGMOwnY95HZmrl+rKTNkhvaIi6M3RwAnomzyCnaCJy+pKXPUyC3zQqRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dFxsl9Y4E5ZCm1QY/zgT7Swyx5ZA4Or4qXPxlv9rV2Y=;
 b=ZsrG/sDp21vIAKV7MvIl8iKzuLaJ7XBejelEqYyJjuq0BvDxwFzX4hS9uqa9Mv6uxF6h47sLsibAKSFuYmTRLmcp4uYitzSt7j6TFYnW+jIYd1tzQoVKxV78FkP15xer/vrEOrfDVRQV8OQfS2STKRUuCT776oTrpLgksLB3/Qg=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYWPR01MB11272.jpnprd01.prod.outlook.com (2603:1096:400:3f6::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:53:15 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:52:42 +0000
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
Subject: RE: [PATCH v11 04/13] drm: renesas: rz-du: vsp: Match the VSP when
 looking up the primary plane
Thread-Topic: [PATCH v11 04/13] drm: renesas: rz-du: vsp: Match the VSP when
 looking up the primary plane
Thread-Index: AQHdjuNklFE2yu6zn0C+S8ZClBz0zLdnhzJQ
Date: Mon, 21 Dec 2026 13:52:42 +0000
Message-ID: <TYYPR01MB660351A125AE37F85FB405E086592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <6a3fe79161eb1967a18fa98d436a3b060e4f1386.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To: <6a3fe79161eb1967a18fa98d436a3b060e4f1386.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYWPR01MB11272:EE_
x-ms-office365-filtering-correlation-id: 3352428e-e8d6-4730-d196-08df5f69af2f
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|38070700021|10067099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: 0Yx90Kegad23zLtluLubQrnc+Gsw5vj65sK06TzNnn3k5ttQR3qgAZw1pfRDnsOPCmeXJXyQldnKuAaRw5ZXVyeRoIYOm2G6CaEEIWq3QOrINeldDOhoNxbA9dSNeOseWBzMS1+uIhMWj2IXgLegYu0wQsgwJeNoTD/P6UXyQg9wWQznArgbhvkS4tbTITq/5a89hmUilsdqfqIWt2YJxPAxZ//2JJBjFl5HbNnGYo4GqAoi0imwo/zPiHM5mB1NZGp7xSuDx5onTcNLhDa0PrmXWuxDRqaYUYbH17aL0c4B7eTmbb7RIZa/V2B0+9VHN2Gt59Sd73zl4MCfI/DtmaU3Xb+QP3aPfy9JDpmwmdYjjEj95IOILQGSr93f5y/nlCbSaVl4m2sY2+PpXnu9yz2ywZZi3vajmvuGCzsQAS+MhXQyXEsCBOQtb5dpLzjPfOZD0wSTus30zyXvcl2nUlrBcyT2mVZ3tm6w4m9qOsqpwNJokb7PJmwwSDeO1lgbOHjp4h76MR7GWvw5FN2hrt/PUYKKf44G3NdQNPZXMOtEfR1ya/ZKyrcFmllJ2xIG/7eHfrjTDjlHyr4ExQ1QJwipujRRGuzwoDosuQmp7Eh7ffTfVal8nQ4Bqz//GPhhM4HeuDW7sh53ANjq99MKrOMUHg5mC9dDs3VTxR5Gmvw3iy7/5/msUyagmhyz0a73Ew4D8RtNkdlb6GQG/9a/C9ewlVhe9MzxeD1adq88Aas=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?s7RhOxkCwKJg4ifxmHDjsH/FSLd/pYo6dheXP8Bew8x6HGrK7ifCytS05Fzx?=
 =?us-ascii?Q?iEh4tK9d8TDEqsZyAT+lGUNAroSOiVuwlZhDVLfYD+/ETy6U2OM4oND0nklz?=
 =?us-ascii?Q?9RDyTxi9kssjDgctuwtQ1PWdCFpMp9+LxK4jvZhr3MHyxpBr0LizzI9OX7JL?=
 =?us-ascii?Q?/4sLJ0skyerl0mY8slAG3v3zeWDULnMCahu7gldqtZv4L3bLkAUdwIU3mnrw?=
 =?us-ascii?Q?dGd/mhESht59f1jVJtBFCzun/kqDYFpkSOQ6F5OkIJGJPx6CPO4TkVTCQjjC?=
 =?us-ascii?Q?DI3ZtqYWDRR/0f4GbmzmLD/RSelsipzMNBF4705qXttPwQ/vYAy4lreJYzC3?=
 =?us-ascii?Q?AtPdxIiKqvETPvBUS6k50Y33MnqXCXTMniVIJO/Ko8tbAkV1XQPcTNmhjWmB?=
 =?us-ascii?Q?zFqlel8Thup8u4XugbtJy/kbr7/ow9haj+hKDdRlgtl0iidrsEenhnnBH6HJ?=
 =?us-ascii?Q?6oF3X0d9XiaVW/POey67NZDz8Y9b+K8DlzYLmL3TPrhuCoK16EiyIoE65RTf?=
 =?us-ascii?Q?ORv7HAqqxVMO886MXSuf0G5OgmILuHNFSmBYmmVgJsf6bIbQ5lv/gQNhA2Km?=
 =?us-ascii?Q?m10RkRl+XMbUYzu7MgQjhwqyA8ght0nKIW81fkWozMkIgHag8ybVdYmbNvUc?=
 =?us-ascii?Q?y8a7y7MqJn3bcAnCQtdB5vY8n84nAgZWwO6yaVwfOhi2y6P3RO8yNS4ORtzy?=
 =?us-ascii?Q?fU4md1f90uxZObSHLkjOutJazhfiBwnDwG9QNTBKowQ9gGLzeScSujixSj/V?=
 =?us-ascii?Q?ko95IDbEDDxkFAdaP3WLBWIHTUBLC5rHwpv3XrvG6yy4ubGWucr7eRxLaP3K?=
 =?us-ascii?Q?E0M23zk2ShwoE553WepspiocWt6mdwr1NfdkGo3foZVSgf2V1C+sg7erQbJY?=
 =?us-ascii?Q?144bLKFwFtRC6SfYW+V2ODenEht6GURKJuZWhsXVGg4JgqggGsnviLxKZwez?=
 =?us-ascii?Q?U3xp/r4T/rClmjxKVaNjk9qtTIy1bvQA4qDYM2IUzEVCf5sOciz5wKEofni6?=
 =?us-ascii?Q?dM01chz7EuPRiYbzIWY4u2//Q5aMH+aYAlbIZq/PwLN3Y3fyHxJxJr7GJ+29?=
 =?us-ascii?Q?zrSUnZqlemCeLQ3m44507G5Y16f1Xs0WGsGfddafGgSieeVrSYfdazI3Zhsk?=
 =?us-ascii?Q?gRe/EvHGnan5PjO/3DmHz5i5FN0dAd1P+Vd0in8+XusfjGIVB95HpzNcFuOr?=
 =?us-ascii?Q?oDuf34KKLMa1YM42SQSGc6Lcwo6qxKnfFWd1dE7ofttX/OoIJ7R+WWxBDFX6?=
 =?us-ascii?Q?nrbw98ITYdBVtesijZ7ju7jniznqlCcg5z2n61gZqMy/dhwQi13sg5FTOqPo?=
 =?us-ascii?Q?8VAIZIUZzbe+QI3MYD5gP50hcoV5TTUyt9YWF6rdThTuHOYzTtwAibysk1Y0?=
 =?us-ascii?Q?3seFIW/BCqSaAbkTWWdbNw7Up2/TNsoMGXJQgfBx/2LOKWZpT3tXZQCx0vfp?=
 =?us-ascii?Q?fSZ4BiWjqkKCYVUBvfaaJXwxzMyYcrC2PoJLYPoqQgFU618H7gMFCTaG3wZj?=
 =?us-ascii?Q?AnAvVm/aSjwL4nHUJpvluw5f1BpcM2eLgq2TBqiiRPmI+A1izdggVez3yKFI?=
 =?us-ascii?Q?U2+ZHkxR/nWIt7cWRy1trrI98pyxHyV78Z8Cdf2MOzvO0LkCnUUHKLnNjS0o?=
 =?us-ascii?Q?1VgnyR3Z4xS+eCwRiTz/KItayr/LHWF1hC+iGmp5mgXQqU9Pl9o9FV8iwWfi?=
 =?us-ascii?Q?iHc7cdhq2CWOk8EXSVTUEamoe9VdnxkWkDBkxYB17wJIHnKkHZAEI8vKAkqo?=
 =?us-ascii?Q?9xR2JY81aw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3352428e-e8d6-4730-d196-08df5f69af2f
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 13:52:42.4222 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: CFn72oxUV6I1/mkcDbJrAeKIxW5ThNm9H9coc5F+eILn4vgwL9m5ZWwBe8CutrhPooMPXQsoUlTh6mS4OZLiL4HP2zx/PWUpzeyjzpfLm6o=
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
> Subject: [PATCH v11 04/13] drm: renesas: rz-du: vsp: Match the VSP when l=
ooking up the primary
> plane
>=20
> rzg2l_du_vsp_get_drm_plane() only compares the plane index, but each VSP =
numbers its planes from
> zero. With more than one VSP, as on RZ/G3E, the second CRTC gets the prim=
ary plane of the first
> VSP.
>=20
> Match the VSP as well.
>=20
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>

