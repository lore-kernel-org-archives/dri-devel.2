Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0AE606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qeTe3YOJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1ADCD10E0D4;
	Thu,  3 Dec 2026 04:51:23 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013038.outbound.protection.outlook.com
 [40.93.196.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BB3C10E0D4
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 04:51:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TiGvD9YQVy8k4tkySG2sKBs4Gzcb+0qDM1uvvuAUR7z0fnNrw0J7rlBkFcV6yamRsS5QflX/GHf+qWML2vp6j8Ce7iUac9w1h3oMCrtBFSIyn3ujPx6XOYTCI+2q8glweI3h7M+6KLhuQrWYK/zK+y1w9FmwOtsClWfGhy3ns90emkpjxO80VAKvk6e5PUD2gf0dvSuI07B6SldMfMoj8Ng9pTm/gBQJ8fyrZSdyEM4AxIf/IhmSQkyzssxNgoyDDV24/y1YnguAPNyfmdy8Y11GbEOBKTh0WdQZIeCHkFxhVDwxqfHexo1B3ccX8bFnfC/RmrCZuL+S+kHoj5to3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XKyVikjPJayz6VCVfqzvlTAGTqDO7viqt/j+RA7vcA4=;
 b=Vv2JC5lZpJMgs06KF2I1/dLzlPdR7q8PHDaU2AXQm3nMBJjbaupfnl2FHGax8D375KI58oyI/zA5rC2x+jscvI6YZfVmC5Io75p2TkPiWBmDIccL7+3oWYq1OiHotGX1Loz1/LRiYnH4T7t0fg1GvVVy4vK0HJOsCYFUCJctthr0/WQy0aGDYb9cDoC91Nxr4feKe1wfJGI0t28g0CREaeYl3BLVynyXxU02c+xuXRZjccBDTwFy8goI3irvxsaQNci0mYWwfV8hB/HEoeptQIk/6W3dQbKkzUqIBmcGQ+4EHq3dgF67QMw0cJF9xyzNM0ie/7CCA6nSgbXdk3/MSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XKyVikjPJayz6VCVfqzvlTAGTqDO7viqt/j+RA7vcA4=;
 b=qeTe3YOJXq3ssWaAg2FABURQzNkeCV48MM29F9QahQfBGtfzSD7J1naQL+kotcKrZJb2TTa2nbIB9kzAszz0+gLWeXpi07ErWrsqim8Zmab/tmW4RC2jUL4I0oRVSMUBwnarRzmEW4+KKSJ7Yiqls6YOKw9ytLNQ+CSifVONFd9Y/Z26XF4iElninf3ofZ08RG09QnAaP7yV5Yv7ZDJgfdaO5qQlt+A82u3vfBF0ionN6zkzEAwjDzYuH5KuPAvGkZBa9Qi/4x8R7KF0jl13V1y3X5xzp3GMcU5bx+T3RNq00Wn8NsaGGnXMoz1jK3nQjj+C5v/B1xfULKLvz0xGug==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by PH7PR12MB6956.namprd12.prod.outlook.com (2603:10b6:510:1b9::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 04:51:12 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 04:51:11 +0000
From: Manish Honap <mhonap@nvidia.com>
To: Alex Williamson <alex@shazbot.org>
CC: "jgg@ziepe.ca" <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>,
 "sumit.semwal@linaro.org" <sumit.semwal@linaro.org>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "virtualization@lists.linux.dev"
 <virtualization@lists.linux.dev>, "linux-media@vger.kernel.org"
 <linux-media@vger.kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linaro-mm-sig@lists.linaro.org"
 <linaro-mm-sig@lists.linaro.org>, "linux-cxl@vger.kernel.org"
 <linux-cxl@vger.kernel.org>, Manish Honap <mhonap@nvidia.com>
Subject: RE: [PATCH 1/5] vfio/pci: Move the excluded windows out of
 vfio_pci_core_do_io_rw()
Thread-Topic: [PATCH 1/5] vfio/pci: Move the excluded windows out of
 vfio_pci_core_do_io_rw()
Thread-Index: AQHdgkA68h24wx5jvkeEexIEtvJYA7dKYqiAgABaSEA=
Date: Thu, 3 Dec 2026 04:51:11 +0000
Message-ID: <IA1PR12MB903087AE6B396EE0A80DEB7CBD4B2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
 <20261202093250.1683744-2-mhonap@nvidia.com>
 <20261202161929.77d44151@shazbot.org>
In-Reply-To: <20261202161929.77d44151@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|PH7PR12MB6956:EE_
x-ms-office365-filtering-correlation-id: 9d4251ee-7745-463b-baa0-08df50f90dd3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|56012099006|10067099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|261022115727099003|38070700021;
x-microsoft-antispam-message-info: nCzmH1nLApgvL8RFklgrSOSA9jXDaVZ0zfh/bUrtNxGDtpoBukBlPfSBfUogB1CYGv1WQy8QlXhCxgmmdz/3P8P2xDUkUqkbVNEGzeJ4GKqjR2oMcGNO4i4hMwYu0LkglUtcsh7ccoDxiaaXzOp8Wyz/hvc7TDFHSUE/Lxq5hYQaJc5Mi8Ci4qu/bw12Z7Yp09K2gM7VegbaDZZvDa/JoWfi4QnACyNqn10SeqBfJ2uY3ygNjqwpfqfzKx2BsK31sm0maumdwK2zO2URUEKq5g9lQIWlyUwFHvQILLOxMjOlVD5MaiKzUlJB1iNwaDnd/trZmFgaJdUQHSIOuw3akeNuYEmzMOum0pNDmZNTFd+kKnhmCo+hjisZ00iNpBmEoudeiUnlz7IO+asdy0r+5J+qWF8drmBNjkJK5HruCswI98DL16pZaO2CZ7R9UFxbMre1VDp1ZXSqZEvm+JZ2WfUv8GMWHs9v40EjCbHY+alERvK3JO36Pzd3t+EfV6V1WCclEMxuxjicR4n0hWo1Z74rSJ7BI+o3XY/D8GFko/7ROOOiLaedMSpv4AzAqYkJv1BbvTtqZrjW4PtqkGrOpFAZmLhYSwWmtKXhq5I0egU6S/MEme9NhUrWsdfYEdPhFS6PHZMo6zRzPdyWSb2mnOSejIgR/r8UhY9WsT/l5AtjXsgsvSPu/gKMQ0a0OeruFilTbS0/WS5cTLYsVLgIM9LvQI0iyEqR/VyE167iMxE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(56012099006)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022115727099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?FZWWycHJjLdDFQ6ro8n7rzQRiUxdvTjxjGuOWZdYiNvxQVc8TmwdH4D+4yri?=
 =?us-ascii?Q?psEfkafzti70HQxM9j3czMLc66m1UIL7nh/Da20ySqnzZ/lSdPK3QR3ISDQm?=
 =?us-ascii?Q?U3NKqfrcs5UOFvo4obyJMUhgePVeI88+TK7DjStBjeZN6B4cWzXVA6N4VSXi?=
 =?us-ascii?Q?8OyQRC2+p2xlaCl/L6M/0hI4QUHqcZEbySCVyKsf/T0p3rLQs/zCLmGuBVOl?=
 =?us-ascii?Q?qMuZP3LT1xh+q1KxrVLtIyg2/WqdHUM+/SNzWFE6XWB99P2l/UoD8fjeImMf?=
 =?us-ascii?Q?2z0gytWHd0rQoxM7iIGzyEHZLCGUTu6lCujqed6FM9/8HVLbBFcjGZahWs22?=
 =?us-ascii?Q?XGRJT5yx+Usoy1VgATXEq5ZqHNXWEmyXxweq3gZuArdqHZ1tTjKTg8E/7y7y?=
 =?us-ascii?Q?rHg/LLCiGrgMCoHsta88OJzrTfHBm3tXnPeLt6opuSSEM7A8kBY7dVVKc4ND?=
 =?us-ascii?Q?xi79da+psfLvmt6Kvx46j5PtRa8MnY0mXLCHMSi5jCAXBhbJkPyC1+lYhCr4?=
 =?us-ascii?Q?TIJvXuPP0tZunBZ/LdPzp3XRfKIcEGUrnodMGSVGIbMYQIMED0MiD/LEnBI7?=
 =?us-ascii?Q?K8LDn77wU51LeAc6aVxNVyg2lkEzc8E0/Y8vg1B2yhhCunYVVTqZJaj51zYO?=
 =?us-ascii?Q?DyHxW6titrOjKVRkVzO41YmC8fBoq+uStJQbud5c+jB+5KFY4fljURs/DUeP?=
 =?us-ascii?Q?a/9W9bp4KMNHP7B5V3wO0y0oKc/w7FxbtzDWc5+4fMn/gyg2GR+EjhiqP1Ad?=
 =?us-ascii?Q?P/2h3Aer6VhSm3vPkl7pH03VThi94rG/yLss6v81ynLEpntn0LZ80BC2EL7D?=
 =?us-ascii?Q?zYfxCfrd+a0Lfiw1d3kZCZ6gwfTvXzT26FmVbLZKg0SOtR2XoRYiGX7iNfSz?=
 =?us-ascii?Q?3NrbCpiHY5D5XzYi2l8m/bgXkd01dLw6KF+iYE0O0/zM+MM0OKbUTc185OXP?=
 =?us-ascii?Q?6EN/SE0iWxEYwkL6FUt6pOGtBBnL82c+dMkJNjlFXmuui6OE0+teI+8oJq/z?=
 =?us-ascii?Q?CNYBdEp8doGeVGmsR4ffo3RzYJfeJS6pZNbCjkuc7ZB8VFLU7OUyC9W+ylm9?=
 =?us-ascii?Q?k9iF+4cN7OwHWdlezXJjSbAoInyvjm4UOjihrVxHjMdBprXkTLOCPxnE9wH5?=
 =?us-ascii?Q?IOgRV2wtPnTaUkNPj7ddB5KByeK4ZhASK5sNBVX0zc9zu7Qhcqjyg+beko07?=
 =?us-ascii?Q?78AHAV4WYIt+m0IUkCq24EZ8vlo1cwuaIQBMu4A9/zC1RCvZ48cXgT97LRFn?=
 =?us-ascii?Q?t8NN85hvl83k37A990syQyFpIEf2YFSSONX8LobZfNpzgIqXhkSTm0VuWuTW?=
 =?us-ascii?Q?7gKKL0W6pQUYlSBGscfLFMoM2oZbefOygtYMNeZHgffKtu0ZzecOMBfBv8P8?=
 =?us-ascii?Q?JHlOZfTup49Gf8TrXdzm7xHdFJPdeX4PRODdMi77BZDyziCuGUyiMD7+4qcz?=
 =?us-ascii?Q?qSA1Po3oHT+u7l8m1P+GQl/HKTM0NklVwAbxXfI2hzrK6Cf9+hF5XwjCRsjN?=
 =?us-ascii?Q?zVj8tOiG6MkH2W6Hnfs0d96PShoJTYKxzyiU9+xvep4tC7us/trTP64XN0bC?=
 =?us-ascii?Q?HgRPBu1SjO+twyT3qNUarp6MX2ztbvID9c/0qHDiSOL+NNBMm8TJszVF49Te?=
 =?us-ascii?Q?1TpUXvNF/EIZKIsm/h3NSGN2zY4L0Q7E8Vp9MlVh7ckgrq+p67USCgjeLJIZ?=
 =?us-ascii?Q?mNm3PEB+o+cpR848PM3g4cMUaWKRhM13MMGfznryuwLMB/0J?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d4251ee-7745-463b-baa0-08df50f90dd3
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 04:51:11.8387 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7mnXuKCtZayeYrR8rvDz7j8LMDe+cvfbewMLaPvvvOkLUvFBD5TQu0pUaY6Y8ZhRVi/Vb/O9miUMIo1V27/Uzg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6956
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Thursday, December 3, 2026 4:49 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.=
dev;
> linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> sig@lists.linaro.org; linux-cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH 1/5] vfio/pci: Move the excluded windows out of
> vfio_pci_core_do_io_rw()
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Wed, 2 Dec 2026 15:02:46 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > vfio_pci_core_do_io_rw() fills reads with 0xff and drops writes in one
> > excluded window given by its caller. vfio_pci_bar_rw() sets it to the
> > MSI-X table or to the part of a ROM BAR past the ROM image.
> > vfio_pci_vga_rw() and nvgrace-gpu pass an empty window.
> >
> > The next patch for vfio-cxl series puts the MSI-X table on a per-BAR
> > list of excluded ranges, and a BAR can then have more than one such
> > range (CXL component register region range)
>=20
> The "next patch" reference should be avoided in commit logs, series are a=
n
> ephemeral thing that exist on the mailing list, and especially here, it's=
 not even
> referring to the next patch in this series.
>=20

Okay, for v2, I will mention vfio-cxl and HDM decoder registers as the user=
.

> > Add a helper in vfio_pci_bar_rw() that sends the bytes before a range
> > to the device in a call of their own, so no device access runs into
> > the range, and fills or drops the bytes of the range. Use it for the
> > MSI-X table and for the ROM BAR past the ROM image. Remove the window
> > arguments from vfio_pci_core_do_io_rw() and its callers.
> >
> > No functional change.
> >
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/nvgrace-gpu/main.c |   4 +-
> >  drivers/vfio/pci/vfio_pci_rdwr.c    | 115 ++++++++++++++++++----------
> >  include/linux/vfio_pci_core.h       |   3 +-
> >  3 files changed, 76 insertions(+), 46 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c
> > b/drivers/vfio/pci/nvgrace-gpu/main.c
> > index 5ddec340b73b..432f6b9c2842 100644
> > --- a/drivers/vfio/pci/nvgrace-gpu/main.c
> > +++ b/drivers/vfio/pci/nvgrace-gpu/main.c
> > @@ -787,7 +787,7 @@ nvgrace_gpu_map_and_read(struct
> nvgrace_gpu_pci_core_device *nvdev,
> >               ret =3D vfio_pci_core_do_io_rw(&nvdev->core_device, false=
,
> >                                            nvdev->resmem.ioaddr,
> >                                            buf, offset, mem_count,
> > -                                          0, 0, false, VFIO_PCI_IO_WID=
TH_8);
> > +                                          false,
> > + VFIO_PCI_IO_WIDTH_8);
> >       }
> >
> >       return ret;
> > @@ -925,7 +925,7 @@ nvgrace_gpu_map_and_write(struct
> nvgrace_gpu_pci_core_device *nvdev,
> >               ret =3D vfio_pci_core_do_io_rw(&nvdev->core_device, false=
,
> >                                            nvdev->resmem.ioaddr,
> >                                            (char __user *)buf, pos, mem=
_count,
> > -                                          0, 0, true, VFIO_PCI_IO_WIDT=
H_8);
> > +                                          true, VFIO_PCI_IO_WIDTH_8);
> >       }
> >
> >       return ret;
> > diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c
> > b/drivers/vfio/pci/vfio_pci_rdwr.c
> > index df8848087681..68008f28bcbe 100644
> > --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> > +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> > @@ -12,6 +12,7 @@
> >
> >  #include <linux/fs.h>
> >  #include <linux/pci.h>
> > +#include <linux/range.h>
> >  #include <linux/uaccess.h>
> >  #include <linux/io.h>
> >  #include <linux/vfio.h>
> > @@ -126,66 +127,41 @@ VFIO_IORDWR(16)
> >  VFIO_IORDWR(32)
> >  VFIO_IORDWR(64)
> >
> > -/*
> > - * Read or write from an __iomem region (MMIO or I/O port) with an
> > excluded
> > - * range which is inaccessible.  The excluded range drops writes and
> > fills
> > - * reads with -1.  This is intended for handling MSI-X vector tables
> > and
> > - * leftover space for ROM BARs.
> > - */
> > +/* Read or write from an __iomem region (MMIO or I/O port) */
> >  ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool
> test_mem,
> >                              void __iomem *io, char __user *buf,
> > -                            loff_t off, size_t count, size_t x_start,
> > -                            size_t x_end, bool iswrite,
> > +                            loff_t off, size_t count, bool iswrite,
> >                              enum vfio_pci_io_width max_width)
>=20
> I think there's a better shape to this series, and I think we should keep
> vfio_pci_core_do_io_rw() as the variant driver facing API.  I'd propose t=
he
> following sequence replacing 1 and 3, interleave the virtio patch as nece=
ssary:
>=20
>  1. Simple conversion from x_start, x_end to a range.  Pass NULL for an
>     empty range rather than {0, 0}.
>  2. Split static __vfio_pci_do_io_rw() from vfio_pci_core_do_io_rw() as
>     the helper that reads contiguous chunks, called by the original
>     function that retains the range information.
>  3. Convert from a range to a list_head.  Callers allocate the list on
>     the stack and vfio_pci_core_do_io_rw() learns to iterate a list of
>     excluded ranges.
>  4. Introduce the per BAR excluded range list, populating MSI-X.  ROM
>     remains a stack allocated list based on pci_map_rom().  Common
>     vfio_pci_core_do_io_rw() call sites now use the list_head on the
>     BAR, while ROM, VGA, and variant driver decide whether to use a
>     list_head or NULL.  For example the nvgrace use case could pass the
>     list_head from the BAR index or NULL.
>=20

Okay, I will restructure the patch sequence as per suggestion in v2.

Thanks,
Manish

> Thanks,
> Alex
