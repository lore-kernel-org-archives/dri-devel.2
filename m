Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938FD606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Iu/0I4uj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0369A10E959;
	Mon, 21 Dec 2026 14:14:15 +0000 (UTC)
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazon11010048.outbound.protection.outlook.com [52.101.228.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28A5210E296
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:14:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P4L5vLsw3mnudYSUmTXg0JctF5UMhC1G0IPRIgT49PYNXBW1Z3xfhj4XvB3qgH1ENOPfVbEsqoEo5vBE1kimOQdBpQ/SEf14Umb0qMPUrv0hc10fRJxCEcJkCITlkSaO7e7Q/vx/QlSWqyaYSt2BwKSr3dmcd+57DqpItXkjz+eqGe+VarQ6iOrqitH/aCMYDbDfawjprQVg595fSnQl2jXKtG+P5NvGkLQkZPIFUmDXXjf09SRytmV7nJPamRGUEXd/a/HVnjpMga0Rdwp2MbcTHr0EBsaV87EmMCMjwvSQnL/4yG+UmMqKtJmg37ceteUZclnWaGzsK5ke/LdR4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T7UcfLBSWur1/o9mXaF0tHmJuQJFRNlDJYkfmQrFkME=;
 b=K35OP1ym9aQtB/VcLlom2/fGHIOgDbI6V3xSKURJQIQ0+JUDTGmYRZlREwRDo3ZVQ0t059denHmG9yOs3aIHlG9skO2NvrHbtL/ocyZei8aSQW2AnFFCUNlQTvT6KObmrFfLsoaaSmH9NDrFB8NHi1WwFUX29m+6yHfWmiOlgmsEF41YPNU1LpmDEgjfqgVRl48wPV3TD5NrqcXVIf05r7fg71q5KX/mhcBrpzF3TT8Fxynq3BQEhs0S1gpLSNwjFRZkT9DPFd33S3rrOKBPToIdmgXsihk+EkSP1G74I4PTuhVc0g1K0h78Ch2lXCWRfX8WnuQC4d9r4Mfazm32xg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T7UcfLBSWur1/o9mXaF0tHmJuQJFRNlDJYkfmQrFkME=;
 b=Iu/0I4ujjdvDtOrcI5Q9xqB88eBMrNPlKVIO73oTLAIrBBgpVqOHfxmcQ6XqkId5Tu6aTjgfrWq1ndU6ZkzLO8rbP1GUqrnTI6+o9PtC/+uZvW0z1Add0bhHWchMrLcCWiQSy0InvLfbs5sy+NClKhBQ98GOLSe+qywiHCZYhx4=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB10383.jpnprd01.prod.outlook.com (2603:1096:400:226::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:14:05 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:14:05 +0000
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
Subject: RE: [PATCH v11 11/13] drm: renesas: rz-du: Support several DU
 instances in one DRM device
Thread-Topic: [PATCH v11 11/13] drm: renesas: rz-du: Support several DU
 instances in one DRM device
Thread-Index: AQHdjuN+YyWkzYgoBUCvXPJqvL8IbLdnjKGw
Date: Mon, 21 Dec 2026 14:14:05 +0000
Message-ID: <TYYPR01MB6603F1AFB955E605BA1985FD86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <47136b78a9a94a0b68af12553ae8cdec9732a177.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
In-Reply-To: <47136b78a9a94a0b68af12553ae8cdec9732a177.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB10383:EE_
x-ms-office365-filtering-correlation-id: b688159f-ff2c-47d6-c342-08df5f6caba9
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|38070700021|11063799006|4143699003|56012099006|10067099003|18002099003|22082099003|261009223027099003;
x-microsoft-antispam-message-info: QBtZHJ300yQ+UyhUxAljZrT9OnJmcHuQljHtqPUpVDApfqhlyNDAfOWbN3NewCuEZ686yw6WbebO9xSsA/czJzKHQ9v7SPwNIijy+D0lTTEqkc6WeZt/rx//Rxx5mJXktMSjNrZ8oMjY9My2Jxgn2qWw6TDbKAC7NfuOx1Ep+GYYMPiRs58BkDEP0Zk8gj+QGamzSo6aWkHrtE0Vi1TKtLoofz2JzBmyxxsUj09dXjpjsn+PRH1KF64T/mI6i+iUqRmLLG/xOEphT6viDoR2u3DVrw+TFWr1Z0XAWB51RVeO+GUasPAYapnc2xPDc8+TNxqjiNcqF7sFjxi5ZrmNJeEmFrw4ndXBjlwoJlm3PRQt0XnIVL3FXohwrbLaxUfImWBz+F6KJtXBgiGvk+SnJNc0Ya6kU+MPI7kGEsEybJIzC2HO5J7hJHDRWwbeP3lhyxbRJT0hTRVzoFrZZCGWd3pByY4n1GuepBKP/eOrpVe3oFpmhGOfvJDF6e394NPPoSxutIT/QvSrLVAczSgD97w4Vt3/lTl+XkGD320IrAg+uxFh9xVv1NOuLHp96FT+mvzGKX8jhhk+0PmHW6v+PDigkp8l9FK9iKbSSC5da7fVdryITLv8Pl/AOMvN1T1pEEfImVRP6Gc6QT0E8fWy6Lz/RuI7/VvuUfY4YzvI8kk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:TYYPR01MB6603.jpnprd01.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(38070700021)(11063799006)(4143699003)(56012099006)(10067099003)(18002099003)(22082099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?mD29lF9tKo2OF7oRVIfmwm25OjG3tVbLZlWB3B5ltPbFmxXJ4Alz1DUCpJgw?=
 =?us-ascii?Q?OpeLNX6i898a1vEM68c9E3qpShQ5bcZSqEvHPisar2/Q4q/OmKV5hf/KS5rv?=
 =?us-ascii?Q?AguFTXemFwZnOvs5YvNpmOa9jCbBDUW/NkO/uwFOgha8pXTGCs5pC7IhyRB+?=
 =?us-ascii?Q?jDEFX9vTtj4ZL2XaxOhezk6ykdZptynILGa2Lbmo8urejgwMym1u4H7b0hAD?=
 =?us-ascii?Q?Twwb3ZrAfpM+77avkxAeVLfDFMXnvfXjDiNfQPZL2Fu9L5fH9uz1DqE300GD?=
 =?us-ascii?Q?zCaC4oo72EPIJg/gqOX0B2nbGpJaJQeuVG05zUDAIZCntS1+2W34+OskUQVk?=
 =?us-ascii?Q?ztlJZk5Xk83FXMQS/zVcnOc53QnivuhfH3EoMu57NtF7ZnDdVDgNTHOGRgj7?=
 =?us-ascii?Q?9hgnDw1BC9k2syf2WFeTKiZWuOd2UEVtg85dR3RWcvJ3RMrvReaYa8ONWxbl?=
 =?us-ascii?Q?JfP2b5um9CV2qotRu27PAUYMpOYi+djkHXqNPsCD6rGSIT5opXOpkNiZ9iCe?=
 =?us-ascii?Q?Rpt7JVs5RwBGku9s8be1mj9tNKUgo3D1Q1rNZoD0ah0tWxphNgUaNqoqb90O?=
 =?us-ascii?Q?+eMGiM24syCz2sdk9D9tDo23LrwQbuKoJYxXRWhF9T86Sh4NFgnymycfgJlu?=
 =?us-ascii?Q?Seq2iOuW7yLrG4YcvvVQN+g4cjwwcH1XKOlyzCCXrNJhcEGPqvfVvRfDhv5v?=
 =?us-ascii?Q?y/fYdXY4yA9bOqCFRCp9XmzhCBXB2OnNjvW6z3cwDkBUP1dVfnv0Kt4GynAP?=
 =?us-ascii?Q?A58cGLlxHMJJutmMni8WOssmp4YHLHyTz0jRF5Z2idD3Mp0uJeFz8OVY+esq?=
 =?us-ascii?Q?hXd65t8fe/EDI4IO2g4Em82Xed+9J3BTK9NAotZjAsPMRk5k9Q3RXhFgtP5e?=
 =?us-ascii?Q?G6j8sJSLWfD3e3Yso3/56rQl1m7fSQecgarWDYrnPejBH3E5CnsfyzlTuwO+?=
 =?us-ascii?Q?H90TaflIBJciTV2KBFcCL01lBWw54v38b5dJJO9tJzOCeBD8JWHhTdUkjg6R?=
 =?us-ascii?Q?nExHHHjjvdRQUp0qLvNRxX0yRnAW+2jv2PyvLRR2ErSIe7Ci+4q16hcelHD2?=
 =?us-ascii?Q?BKBvD68JSsNu+nu2jWU9F6X4gIWFh5whGQI85GvOSM96Wr5bRmUavuPZDSOf?=
 =?us-ascii?Q?skUD4FbuZJGMHSrsL6pMSrgsJl9V8atHuSu6x7TuzDvPD4wUMzN8tDZnLLXk?=
 =?us-ascii?Q?JzdY7DQja0EO8kVzqBzXSrIpfGCeGKDKN5AuORLtDw/FiwKOh7OQUn235Ux4?=
 =?us-ascii?Q?8Jbc3fvbaQnkNidvH9DBv+zxnETfYu3nREjbPuSjCjduNSJrdv5f7GdRtKt0?=
 =?us-ascii?Q?m6cdI9ernjlanMuy4ZgOwM/B0NEB1KZ49F3acMH6cJxNeDmjTByWoUKT2TvI?=
 =?us-ascii?Q?dj609inXK5My00BJUGwmGGHv+Kr0bYa6kDh0hBCIpPxRX+LNBqDZXp5Z3GsL?=
 =?us-ascii?Q?xxNLANk5umBg0NgmI1DGzioR4qXS/PN+LnIbLaf8mq0oTJfTOgjmcCVk0ydZ?=
 =?us-ascii?Q?NUBx8DNFj7BG1yay18K3N3InspbpdDz8iyso+lo3VtVLsSeIt3+dxbi3V8Na?=
 =?us-ascii?Q?nBuIMWVcoLTNxibnne/bdxRCxTaKVi1f4qae7UEDw6ScdEKKVPXqD1LZN0KV?=
 =?us-ascii?Q?qoFzGwWGlgPNqe6sP/FHLsqBFtItE3WOSn5k+yhXzh35QDvBZIi7wE7XgiDJ?=
 =?us-ascii?Q?lA8nY+zRVg0vCvy3mE/gik/g4yHZxnYUag4nBBsWCN3OfMpopcPM7MTokSdg?=
 =?us-ascii?Q?x1ctV96CXQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b688159f-ff2c-47d6-c342-08df5f6caba9
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 14:14:05.0686 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GjUjLuKVX+Jb5fE+2sQyRFA7TDF4GSKyZ37kVPExcuu/m/mJXDlnSoOPaaM7zPgpGZPPpTc55sfKActzdFRkavcZcOqR/ThXt3f6B+4vLhs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB10383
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

Hi Tommaso,

> -----Original Message-----
> From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> Sent: 18 December 2026 11:30
> Subject: [PATCH v11 11/13] drm: renesas: rz-du: Support several DU instan=
ces in one DRM device
>=20
> RZ/G3E has two DU instances that share a single DRM device.
>=20
> Add an RZG2L_DU_FEATURE_COMPONENT flag and use the component framework fo=
r it. The first
> available DU instance is the master and creates the DRM device, the other=
 one binds to it as a
> component.
>=20
> If only one DU instance is available, it creates the DRM device directly =
at probe time, as on
> SoCs without the flag.
>=20
> Set the index of each instance to the number of CRTCs already created.
>=20
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

As you mentioned please send v12 fixing sashiko review comment[1].


[1] https://lore.kernel.org/all/ayV72A5RisPGVxFF@tom-desktop/

> [Severity: High]
> Can system suspend, resume, and shutdown run out of order for component D=
U
> pipelines because no device link makes master a consumer of dev?

Cheers,
Biju


