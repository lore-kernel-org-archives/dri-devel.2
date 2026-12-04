Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756A3606A332
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=KxSE3G5F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D279A10E655;
	Fri,  4 Dec 2026 10:05:44 +0000 (UTC)
Received: from TY3P286CU002.outbound.protection.outlook.com
 (mail-japaneastazon11010042.outbound.protection.outlook.com [52.101.229.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F256B10E655
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 10:05:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b8tdSsSOCixJsbwVvp2DUtj0WZP1g1Q1JGnGwsFvVrEZWYPlyZXdz0cz+USDQBsvg4qHLk6zPTrjjOG25Co0+dskccfw3/+sLysrQhAM9ini1T+jwPv+Ei2fPn5ahI0ZwZgKi9Qy0jqvtyP+Nv2JuuYDdMvIaCaTP8vYm6iQdH8W8XKRPmyCu4h1wVEQvg2p4Vcg2ZLUgUwxVd9/fj6jnrrqn7uQh0JrZEmrK2fSrdBIi1lcK6b/SsCcEdOy/yFGJvnCBkd5hi98v1mgXpG3JfSfl2GPf8aBgw+pQE1+VUUxm2+Z8TbcG1zxqjNlPlSAl45Oru0yoaS1f3Kq3XjydA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IejT+JPzhe7d0w8UKOdxuZIG9CE2X8ExJAkQg4rB+pI=;
 b=dIT2KkxmoweNJXCNeznwjdhf5bKf21BAm2V1EVA33/4/2kzbuJsI68f+TnxjixIj55+cWk7btaA9WFfRyWSKA1Yxnb3so+epMeR4QeRC3Q7fFjDi6I/RcW+P3G/0zsJ+lZuz0bI2zozTBQ2Mp/2ZnI+ikHla8yWDVLw9qM7gNsekrwlQ/8YGqrcIguhm8FWvLtCXm/g1uoTk92V7juVP15OUNy/YNs4nGw4J2hmvqZLaHYF1d08GZ3LbM4g6ieIIo3odHn5Ura1kCUqAErEQhmTWRUbPfRWE3JjBBX3WYufuXkjR4CTycQtTDvK9md9gSWgoAMsFQ3VUPBiga40nXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IejT+JPzhe7d0w8UKOdxuZIG9CE2X8ExJAkQg4rB+pI=;
 b=KxSE3G5FoYa2dCelKmbAWo+CS7nSt2Evxui4jXIC1y2HoJrPhzXRWM0fy3Ub93Elb314pNmf0Ob96WeXJbVdfWbtD2iPuBuraJZrgveEtgdXDz6lD5QV3UD/eRNAY9uyoxEFJxc63tKcthMcEZGOHf9w7os74Ff7ZvVIXyDlK34=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TY4PR01MB13524.jpnprd01.prod.outlook.com (2603:1096:405:1db::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:05:32 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:05:29 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Prabhakar <prabhakar.csengg@gmail.com>, Geert Uytterhoeven
 <geert+renesas@glider.be>, Stephen Boyd <sboyd@kernel.org>, Brian Masney
 <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 Prabhakar <prabhakar.csengg+renesas@gmail.com>, Fabrizio Castro
 <fabrizio.castro.jz@renesas.com>, Prabhakar Mahadev Lad
 <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: RE: [PATCH 0/4] clk/drm: renesas: Improve RZ/V2H(P) MIPI DSI PLL
 parameter selection
Thread-Topic: [PATCH 0/4] clk/drm: renesas: Improve RZ/V2H(P) MIPI DSI PLL
 parameter selection
Thread-Index: AQHda7e5GYMaJfVyzEGcpc65aBFgpbdM1ibg
Date: Fri, 4 Dec 2026 10:05:29 +0000
Message-ID: <TYYPR01MB66039B90CDBDAD324AA72170864A2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261103172057.617203-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261103172057.617203-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TY4PR01MB13524:EE_
x-ms-office365-filtering-correlation-id: fabecaac-1d9c-4c90-dc22-08df51ee2037
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|921020|38070700021|56012099006|261021121427099003|10067099003|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
x-microsoft-antispam-message-info: 5t7Ie8xVIaISIIKZSWfWs3dsDu1StQjtq+KdvMjK/2d4zNO/5vuCzS4i0+xzBpysbovuP5tam/WUOBg2XGWuTccX0H2HTWAnR9mAhvwPUXA2Ep/p5eNNK2sAa3pfbEnoQVyk1xMcoUJEpO6xbCs3zi3a5dBrvEiRxlYM3Cq7DWp8Eyv4XeG1vKWXlbKuV2F6GRcgK6fNjRgkmsQzhtz3OzrVHxIkb1Me0JhkRTaSzM0BX4vOvpmQMsZhvByOoG/nZhnY9Z8NFKnzeRgnvGJXw/+2all6jix7hmbdLAi+T2Sk8Oiqfb+t37GL195x0AsXzLdBESAt2c1wX/vfFctXEiLrOg6Lw+BQT6NvfxbXHE9mnM9IbYcvwih4J2cRK/zxCWnmrkrkjOj34etK3XIiT3XYoB/NSt8Yp94K1mnaa2EsGHU9BXkZX7OiilZN2DS5/4f0TvdFo9cVtFRqqvT/oTQaVTqj5XK8Fs6wtw75VGlRjhWanIXyIRyMLs0vwtYUKrzGBQaqhWLy+Rn0qMmBCBiBzn1Rrr1cQixanvcKcnUzgRvSHnoep5BEZQaUCSOTCoyf74AV7Vk9BBK9dQtD4IsOMpL5RPSvtSABeMyKmAyuq0XlMDhCW6/O5BQ2vRsmKnXeXE52IwGjPpOXUz3ItFr8Xex6xBjjsXX/Ji+cky3oam0WZQhUP1JH23d6GHMM
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(921020)(38070700021)(56012099006)(261021121427099003)(10067099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?75cfdtZDjZwRGTdq4xV2V95u+ZGZkfFVSeFxFVSzTaWR9fbzVicW9Pblt2Q4?=
 =?us-ascii?Q?qjqeQhC/ckR9lnbwnwhivKzozBntpWl2EaJe0K+fDPY5lnx2+le5DQ+nyyVT?=
 =?us-ascii?Q?IFkgsPK3/IRpf2EtyzRnmLK1ZptkkXjilqWI1mMJmO6z+Yd2/bwKv4mZ2h3h?=
 =?us-ascii?Q?cGXK0KM6j1EjkqmbP6duPMAbWxDbSQGQhD5hoKHoEGSpDMI9/YeFNXma7Wfc?=
 =?us-ascii?Q?GUzbNNVhILP06LgC42d8/7GvD8r5dC/fBgypP1B/rfNEWHU3/Bp/G9ckR4di?=
 =?us-ascii?Q?q0+4ENK42FyQSNxGR3SBNfa1O58fIKjZObRCPo8ow9Zgony3QxT6iMY/Re1V?=
 =?us-ascii?Q?xh3YgDaZl5mVVvUbN/REzfCCbGX2QO9ROdLcnWRIQ7thYfnXUkHwrdKu3wRa?=
 =?us-ascii?Q?K3wSncGCpsTzjYSLa95Nr6DMMq9FETIitAyZYKcdbAfYvwFfatOGiZq9toe5?=
 =?us-ascii?Q?hPwQCnUW9cGdFtS2iIHHG/TnWXzkieOIpTXcxIktvtYT3PYc3Tv6Dw8ut39u?=
 =?us-ascii?Q?plu80+B1/f5ZfR1mD4QcRuXa/9k4P5tgwxG/a2oZoEfgzlvLdMZ+hIXnIMvS?=
 =?us-ascii?Q?3kgGZXnvMiNnsKw44AWLiW+/Hn+ZiFvH1bZBASvjk6GgNJe81wYN1Z3fOWsc?=
 =?us-ascii?Q?pGp6KjHrJSvHF9IAeKnClunf77g5Cy12N6uDB+qP79ViCs7szRKPnSzKr0X1?=
 =?us-ascii?Q?0U6GfVDjmNemQaNzEBDftVwIvVGOMV5hu/2tmczXUg5ZG0XoYbC5ossdokRU?=
 =?us-ascii?Q?A+eN8IVMz/NdhoEVAT0wc7O0e9CXhzbdkxbMLtjiMtr42nzzEJ9OB+V0WHV+?=
 =?us-ascii?Q?Sah/THI+bjDcG+9NVVMIe3WnacFm6qpUYha3NX8ZE8u8gWcN8/wHHgryiQym?=
 =?us-ascii?Q?LyAnULnT+rBYyh14VQHaNZlYxIUxK0HIsM6zgTnuS4xSuC2b+EmmJOB92vIN?=
 =?us-ascii?Q?LRjnlzxNXCmldve/iWxvci5pOsfV4I+OtD0fqkKQOhK5YKw0rT+WTYgNCaZd?=
 =?us-ascii?Q?Pyf/O4vjm2ttT5kUE9xhrzOzdPhyvM0v7Be+yt06a1akdm6OMnIKpH2hawXo?=
 =?us-ascii?Q?rF9a22CL5ToDRV40L3JPKrr//fbG5OhR4Do1q/sDsqOoUU9ds4x8dJlyRElL?=
 =?us-ascii?Q?W0YZ5JbA1JA3OC3ulMhrrzUE/IlurpSKJO5O/yVEqtrehw/vgO/BIBSo79Zg?=
 =?us-ascii?Q?1JlYiA9M9fj+Sw+PXnGzgtYn1aF3ybhdHxQ2oWHnXqFt0ipJN9hPts5bkgC7?=
 =?us-ascii?Q?LpKKNyqyaoq9YUFNc0GtTa9XSe+kbVE+H93ONNtY3TohDh4ULRfKapVZr9gx?=
 =?us-ascii?Q?+NbG8FrlV9I1QwHXx9CMHZj3CIF+WaDCtp2oPp2nzqO/LD9DejAxI8YMhJlv?=
 =?us-ascii?Q?TRE0YHq/eSlVW/trQjeOcqDEd2GPEcEDDGPDkoIOVMm8MTUOUAYl5hp5MYWL?=
 =?us-ascii?Q?c7Cf6rQ9MiTF9kOx3I2iP+0If9CWbzo7ws0ibGt2fknpFxgFXFr6+cKg1/8b?=
 =?us-ascii?Q?mCOPs8EStDPgt5WIicmKdxup+naW3pZz7QUBSCW3jIVbcVfaEesULDElnz9f?=
 =?us-ascii?Q?suWq7Iw3dXZx9eTP6M1E+JOwA4uYAb3BV8g8cjz0r92PnuTLKQL7vj+jR7ZG?=
 =?us-ascii?Q?pFosrtHQdl+0gUIc/y+o1nEBQ2w9KVSc/UR/y9lb3zMMYsExYTQtm85YzRCd?=
 =?us-ascii?Q?SVDdVffNk8/8yDSnHDKJts23EVG5CjPPU0kv3DNjlZMal96LmJbhqmyPtuFF?=
 =?us-ascii?Q?/mn6DgGfdw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fabecaac-1d9c-4c90-dc22-08df51ee2037
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 10:05:29.4400 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 51+J98Nd/AVcCLitZIolzfmUr9vGLKQNkfc+5EJpOuyAXqlpXj1XgMlwGr0JiGuXwECn0yId+fCBrG9VsplmNboBP6DWRzoLC3wgW8OEb3I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB13524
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

Hi,

> -----Original Message-----
> From: Prabhakar <prabhakar.csengg@gmail.com>
> Sent: 03 November 2026 17:21
> Subject: [PATCH 0/4] clk/drm: renesas: Improve RZ/V2H(P) MIPI DSI PLL par=
ameter selection
>=20
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>=20
> Hi all,
>=20
> On RZ/V2H(P) and RZ/V2N the DSI HS clock is derived from the pixel clock =
produced by the CPG PLLDSI
> and its divider (HS clock =3D pixel clock * bpp / lanes), and the PLL in =
the DSI block has to reproduce
> it to within
> 0.5 Hz. A display mode is usable only if a single set of CPG parameters s=
atisfies both the CPG and the
> DSI PLL constraints, but the two were checked one after the other instead=
 of together:
>=20
>  - Mode validation took the CPG parameters with the smallest frequency
>    error and only then checked the DSI PLL. A divider that lost on CPG
>    error alone was never tried against the DSI PLL, so modes were
>    rejected although another divider or PLL setting would have worked.
>  - The PLLDSI divider's .determine_rate() runs its own search when the
>    clock is set, so it can pick parameters other than the ones the DSI
>    driver validated.
>=20
> The first two patches add the clock-side support, the last two make the D=
SI driver use it:
>=20
>  1. Let the DSI driver cache the CPG divider parameters it validated,
>     per PLLDSI instance, and have .determine_rate() reuse them when the
>     requested rate matches.
>  2. Add rzv2h_cpg_get_pll_pars_validate(), which offers each candidate
>     to a callback and returns the first one it accepts.
>     rzv2h_get_pll_pars() becomes a wrapper passing a NULL validator, so
>     existing callers are unchanged.
>  3. Evaluate every divider against the DSI PLL limits, keep the one with
>     the smallest DSI PLL error and hand it to the CPG using the cache
>     from patch 1.
>  4. If no divider gives a usable pair, search again using patch 2 and
>     take the first CPG candidate that is at most 50 Hz off at the PLLDSI
>     output and gives a DSI HS clock error below 0.5 Hz. 50 Hz is at most
>     2 ppm of the 25 MHz minimum PLLDSI output, so the pixel clock error
>     stays negligible.
>=20
> The cache in patch 1 is indexed by PLLDSI instance and shared by all CPG =
instances, as the DSI driver
> only knows which instance it targets. If there is a cleaner way to hand t=
he parameters over to the
> CPG, I am happy to rework it.
>=20
> Testing
> -------
> "modetest -c" on [RZ/V2H EVK] (DSI -> ADV7535 -> HDMI, 4 lanes,
> [monitor]) lists 27 modes instead of 21. No mode is lost, and these are t=
he newly usable ones:
>=20
>   mode        refresh   pixel clock
>   1920x1080   59.94 Hz  148352 kHz
>   1280x720    59.94 Hz   74176 kHz
>   720x480     60.00 Hz   27027 kHz
>   640x480     60.00 Hz   25200 kHz
>   640x480     59.94 Hz   25175 kHz
>   720x400     70.08 Hz   28320 kHz
>=20
> Dependencies
> ------------
> Based on next-20261102 plus two patches from Tommaso that are not in that=
 tree:
>=20
>   [1] clk: renesas: rzv2h: Forward PLLDSI mux rate requests to the parent
>   [2] clk: renesas: rzv2h: Report the DSI duty cycle from the LVDS divide=
r
>=20
> [1] https://lore.kernel.org/all/20261029-tm-ssgrlpcsrc-2083-v5-clk-duty-f=
ixes-v1-1-
> 47f23de6bdb1@bp.renesas.com/
> [2] https://lore.kernel.org/all/20261029-tm-ssgrlpcsrc-2083-v5-clk-duty-f=
ixes-v1-2-
> 47f23de6bdb1@bp.renesas.com/
>=20
> Geert, Biju: I would suggest taking everything via renesas-clk with an Ac=
k from the DRM side, or
> providing an immutable branch with patches 1-2 for the DRM tree. Please l=
et me know which you prefer.

Acked-by: Biju Das <biju.das.jz@bp.renesas.com>

Cheers,
Biju
