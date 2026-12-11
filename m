Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D795606A334
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MzOhanep
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B8D910E147;
	Fri, 11 Dec 2026 09:29:47 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010065.outbound.protection.outlook.com
 [40.93.198.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2902E10E147
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:29:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PPHmCqR/lTGKG/srLsh2H768jH/vdisIvMT8sVuAcUirkS0FGnrv/48VN1QEZKKjzaS+VIAWxRsgSg0AjokE0KlZ9MU8fgAQ7OePFQwCSfYxbg1kxEcI/RG3ABhcOgMLut4d2iV2hWczHzZpsIH/IS4ZkJQBhEGAwgoyvioAvENy1KWp+rqc34CjqD7+SAcE9y941aP+RQXBkmlV7mwxzBHEyla84zhQjVdHav+1yaxG19hMTXz35q9eiWihk42u08jXXzBXlZopLu2VfW2BYpMCA8btli1oY75duPWYg7EO0VscNSzDQpo8NQ4dsI6NmEXTDPcxHKud3KfsUuM15g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h+mGwMWxhq+G5ymACfhd0kxivj1gDMMGpZnm2nG5QS0=;
 b=QbmCQeT0pLIe5dNbfLGTQcR5rh0OFGDGWatPvNZwVNTTDtzG5b7qOcXTyx/pmrNp9/eVi3XNznwiwLgzXrH/TBpStjC5rEE4kHid/X8AwJ3e4B2YvEI9vNBM0jgQcNBAjR5BJP/mc5lq2U15iAT8h86p1Al5eBs16ZaNEUJlgffy8kOFRZ1HqOYFpTHWzzZwCvLNXRSzCR9sy9JcWxaQBqPdpFTMpzD2kRuAdtpLi7maM4HzU4LMsZCFwJMXsAmopysX2RvCMELKRMIPQZwPHsjQlS4DsBDMdpjVXif2MdrmyDFdGcqJMX/2kbKs9N9HCDlTs5xLU+ARftASk0VRkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h+mGwMWxhq+G5ymACfhd0kxivj1gDMMGpZnm2nG5QS0=;
 b=MzOhaneplxWwHuZ/N3tMMt209arfcRGCenMC83TFGJXWYwXeSLsw1KXWF2kCqVFS0ZPH9z9a7zbBOhv2BfNAjn9LmJyKyVNptyCIx7+iOTNWK7n9cFgmXdCGtOhAueHXGqGhsrvAkHOZj+xYDWWuv9qX0ZtKm4w8Ex5oPrELPQOQ9uXl0w4PvLAn1UQiRbRxXYKSq+kHl50bgvzo/jlvOh4tWWeuZ1TU5gmVg1+2/JEw/ZcYKr6OHhuO44EI2iucZ3j97LnMymMGFsgQx2mZ0BbE0OoyQ7jU3rbFgsY3K2ItXNpkq6h7E07DubPsu8clx092+Nsx+icei2S+HEfzow==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by IA0PPF7646FEBB5.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bd3) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 09:29:33 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:29:33 +0000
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
Subject: RE: [PATCH v2 3/9] vfio/nvgrace-gpu: Return 0 for a successful resmem
 access
Thread-Topic: [PATCH v2 3/9] vfio/nvgrace-gpu: Return 0 for a successful
 resmem access
Thread-Index: AQHdhX7V0geb05HhKUuofmcbYprlurdR9gSAgAWYobA=
Date: Fri, 11 Dec 2026 09:29:33 +0000
Message-ID: <IA1PR12MB903008C7AE9ABC34DDE78C06BD532@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-4-mhonap@nvidia.com>
 <20261207122357.10fa96d8@shazbot.org>
In-Reply-To: <20261207122357.10fa96d8@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|IA0PPF7646FEBB5:EE_
x-ms-office365-filtering-correlation-id: 9b3204fe-a0f8-43a4-2b19-08df576943e0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|38070700021|261021121427099003|261026121527099003|261022075727099003|10067099003|261026140227099003|56012099006|261102123227099003|261021123027099003|261022113327099003|261009223027099003|261028144727099003|261022105027099003|18002099003|22082099003|4143699003|11063799006;
x-microsoft-antispam-message-info: Jqn7S/H9ytIW10WWzHRH24CRYOxtRZwYVA/wa0jUkIA7j5KGnmJsi822Yf/iSkQxL7Galr1/B/aq3m+JUYLU+91VFJ+AD5JrfMzx0A56o6F+F2elAUcve7DsrHQHT6o6qyAvUuEsUD2xDsBjmAu2t2oMLucHtANsMHwcrC4/mPUeeB/tOPa+hmv27Ek2YNmv/Go0AcogeM6TjuQ8cWWRXB6e5tklhV5UJ6fBjpb1p95EQ8A73/RoivWaqiryXCPYTOBvhJHzFQWRjI+kdM5B6eiVFUBaKNThElzdr56rbKCcSE8WrWSjXLmDknb+RTr0BQOGJnEDoEM8rQ1KBIghWceHdd6oLfwwrqQW+Twcgd3uZAaWkZkD65ZfWjatREn2Q+P4zHduhzncioBg2szyRJ+vRMLAp1iU3Eg1lTvPYCx+Fbhlf54hWajMVmLh56NH+4D+7cFO1AZiSUcreZOqw3vQ3t8svNqLR4UZ0QhY1B0BzNDPCd2hoBkoS9oHeHQ0FcIlHZDy5RiFaQnt84zOCrRe8hbYYILDxb4Y+nOaTP9Xb8/zyonRRteTOmNx2KMGlKtJ8SDvMQcSLwbCTMVn/14DB3Sv9cpxVfMTP/Vf1a6t3KvHVAfbpeqRksYJJA0C7AJDhFm8Hwo4dTIDNf7hDEIb70B1lHg7IAgRcab3t5Sgu6SPf5pxXj9quygLxMGPuLdce+jnwSJpstJAFwfVjJ2k+YXwZrv/DCiUxmSWhgg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(38070700021)(261021121427099003)(261026121527099003)(261022075727099003)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261021123027099003)(261022113327099003)(261009223027099003)(261028144727099003)(261022105027099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?fplZrrsD5SNUlPpDigCwHpybDl/JFB7bYEAE8wY5kTcSCDS6lulMxp5IJ2Z+?=
 =?us-ascii?Q?w96IAg8xyA0Rf3eT/LTLB0i2ENQxSmmwsyy5XsuiXLs3NycdjvhXvm0GbI2q?=
 =?us-ascii?Q?1utXXdoAi1yikT8AxvhsfEcgyOTlyrVwy1gHO9NomQO+iZGsg22KXVThwH21?=
 =?us-ascii?Q?8h7YYrlXaKyRSkZ1XMYw+fgysO9w0Lb2Fu3s90E/6CQ0Vgr1y1mG7X/wEQrU?=
 =?us-ascii?Q?0iTy6VGX1iYP1vpMtS23ZpLgpuibA9puTsN408PPeBrb9aUjySnPKVNDDQ5D?=
 =?us-ascii?Q?KKHGnyrFMKXDSg4TrQ4QXDN3c80lVjizIqNpc7q01m7edX8SmDMFbr/EtYzh?=
 =?us-ascii?Q?5E7i2mOL32eF/vL4t2raDjmwaW+bopYeGpDbcz9qeC/mMy8dopwkyo+dFPaY?=
 =?us-ascii?Q?sL1+KEPtuJagEDyuPb8Q+IbwqhSI+PK8Tr0RhYZdRjwVmbLOYQm86a0h56qx?=
 =?us-ascii?Q?CX/uwU6S4QBivHUaUhaaU1NNTjDKpI0ZI2twgZ9AM76ZumAqRAE33GOWVoM5?=
 =?us-ascii?Q?m6MX6QSjf56c49i2b87J1r4/DTiUklPydTuhXz+u8QYvCpRm1aQaowR70SGB?=
 =?us-ascii?Q?jCDI7Sfh4UxkV0KMXgjag5JwNdR6RPAn1+8Nw56cjyKXaPEGsQKAqPx1Jg3m?=
 =?us-ascii?Q?VuCzASC4d2d5IbFdfYAcZ4o2Xj3EowQmL+1M9o4/oifiihT9+rBdJTlg2x3z?=
 =?us-ascii?Q?n3XulA6kduE/1kQMr0uGNqA+70LV3f4D0uHvKlyFs7qNm9Lm5tyhPGr9TpXI?=
 =?us-ascii?Q?/PzicICWLxf2TyxpSVnpWIA77rcyIbwJ1EXXFyHaPe7ILWJnqCnn9y3yFNoW?=
 =?us-ascii?Q?HINRiyUu8rB3ytloR7xOzKKEdBGcn6FkDL8Ng8Y0O44WWoZ9+ch2HmkOC6jv?=
 =?us-ascii?Q?OOxOtYI3hjd1S8ji18KvfkBeO0p9RJXV+++ujLYib8Oon6e2aSP+baeYSBOV?=
 =?us-ascii?Q?Kg7MjA2dBVdUIWSh4oqTEPM3tvqCHh7sNusXgpbgezYEALJdiCbS75j4g828?=
 =?us-ascii?Q?EJsaSj2ZtQurUSnzQXGb3jTKajCqVngw8heI76vsu/enhgJuovgBg9HX2jwd?=
 =?us-ascii?Q?FA2GP7bDJGVzgaCmhTfcJ+YBkLUb1Rr1xwr11MDDUgJNVJuqdQ9CpxkHktOt?=
 =?us-ascii?Q?Vp8MTBibwT42prxfKVqwa5Jnt5Ra1lzLKUSRr5BJT6rsqiHlKVYdU9lJ5hTp?=
 =?us-ascii?Q?dAZfFK8ZkzxbIxHJB6Np1/mEmXnQF8YaUD6nlfvZjw2+wc+E0Y48OlJwcFFT?=
 =?us-ascii?Q?UttwTwP6zZH2zzGHM9XFCuRaZyZdxDJa9wL7h1nEQGQeRj6LSuiJawf+VKBB?=
 =?us-ascii?Q?R31tnf9aiUE/RWVFKrZcoKQzEzo9FiOkhV6FNAKEkzPb/YiM0GX5MHbSdRPw?=
 =?us-ascii?Q?YfNZEB5RHQXDy8FO0iFwZqUvpbYY3WoGQXuFoufxVM8qKpkU2tAT9zuVCasH?=
 =?us-ascii?Q?TZ5kM0L9D4GUNSLMXqMZqVAf8/BpYumw8t9iPQmGlaJndwsIsgTGueNvbmfp?=
 =?us-ascii?Q?nYGN8gNUr5p4XN4Lx5eUox0fnTPe+tDPv8AZBLdd7p4i647WfsyLXy7uKb31?=
 =?us-ascii?Q?6c/lFtcNNbgdzLbCQIVu2VMoyLkSnUaez9ZajdBEod2/Msj5DofxJ6VRU4WU?=
 =?us-ascii?Q?VJ4GN23K6hWKrlVpcMVmscQ/b34YSW5d3o8UHKcQ7vn4WpxrC87nbtFmmvqw?=
 =?us-ascii?Q?RSjVvzylCm/ipq7XInjEIIokGvLp5OLcYS3RllQ7k2sTNNPu?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b3204fe-a0f8-43a4-2b19-08df576943e0
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 09:29:33.1384 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fDeqJdEgnKxHjKU4A91vIVJzV4mgTHyBkPKiXSXypUiBs7UDke1vwhD8B8Bn18m51YHjcZECh0TpGxmXrcrxhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF7646FEBB5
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Alex Williamson <alex@shazbot.org>
> Sent: Tuesday, December 8, 2026 12:54 AM
> To: Manish Honap <mhonap@nvidia.com>
> Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> sumit.semwal@linaro.org; kvm@vger.kernel.org; virtualization@lists.linux.=
dev;
> linux-media@vger.kernel.org; dri-devel@lists.freedesktop.org; linaro-mm-
> sig@lists.linaro.org; linux-cxl@vger.kernel.org; alex@shazbot.org
> Subject: Re: [PATCH v2 3/9] vfio/nvgrace-gpu: Return 0 for a successful r=
esmem
> access
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Sun, 6 Dec 2026 18:08:37 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > For resmem, nvgrace_gpu_map_and_read() and
> nvgrace_gpu_map_and_write()
> > return the byte count from vfio_pci_core_do_io_rw(). Their callers
> > treat any nonzero value as an error, so a resmem access returns early,
> > without advancing *ppos and without the 0xff fill of a read past the
> > end of device memory.
> >
> > Return 0 on success, as the usemem path does.
>=20
> The scope of the issue isn't well positioned here, we can return short re=
ads and
> writes and (depending on the caller) will continue at the next offset.  W=
e're
> typically using QEMU, which exclusively uses
> pread() and pwrite(), where the positional update isn't used.  This fix i=
s
> therefore limited to streaming use cases, ie. read() and write().
>=20
> > Fixes: 701ab935859f ("vfio/nvgrace-gpu: Add vfio pci variant module
> > for grace hopper")
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/nvgrace-gpu/main.c | 22 ++++++++++++++--------
> >  1 file changed, 14 insertions(+), 8 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c
> > b/drivers/vfio/pci/nvgrace-gpu/main.c
> > index 5ddec340b73b..40bdb83cd8e4 100644
> > --- a/drivers/vfio/pci/nvgrace-gpu/main.c
> > +++ b/drivers/vfio/pci/nvgrace-gpu/main.c
> > @@ -757,6 +757,7 @@ nvgrace_gpu_map_and_read(struct
> > nvgrace_gpu_pci_core_device *nvdev,  {
> >       unsigned int index =3D VFIO_PCI_OFFSET_TO_INDEX(*ppos);
> >       u64 offset =3D *ppos & VFIO_PCI_OFFSET_MASK;
> > +     ssize_t done;
> >       int ret;
> >
> >       if (!mem_count)
> > @@ -784,10 +785,12 @@ nvgrace_gpu_map_and_read(struct
> nvgrace_gpu_pci_core_device *nvdev,
> >                * BAR through PCI_COMMAND config space register. Pass
> >                * test_mem flag as false.
> >                */
> > -             ret =3D vfio_pci_core_do_io_rw(&nvdev->core_device, false=
,
> > -                                          nvdev->resmem.ioaddr,
> > -                                          buf, offset, mem_count,
> > -                                          0, 0, false, VFIO_PCI_IO_WID=
TH_8);
> > +             done =3D vfio_pci_core_do_io_rw(&nvdev->core_device, fals=
e,
> > +                                           nvdev->resmem.ioaddr,
> > +                                           buf, offset, mem_count,
> > +                                           0, 0, false, VFIO_PCI_IO_WI=
DTH_8);
> > +             if (done < 0)
> > +                     ret =3D done;
> >       }
> >
> >       return ret;
>=20
> There's a simpler fix for both:
>=20
>         return ret < 0 ? ret : 0;
>=20

Okay, I will update this code.

Thanks,
Manish

> Thanks,
> Alex
>=20
> > @@ -900,6 +903,7 @@ nvgrace_gpu_map_and_write(struct
> > nvgrace_gpu_pci_core_device *nvdev,  {
> >       unsigned int index =3D VFIO_PCI_OFFSET_TO_INDEX(*ppos);
> >       loff_t pos =3D *ppos & VFIO_PCI_OFFSET_MASK;
> > +     ssize_t done;
> >       int ret;
> >
> >       if (!mem_count)
> > @@ -922,10 +926,12 @@ nvgrace_gpu_map_and_write(struct
> nvgrace_gpu_pci_core_device *nvdev,
> >                * through PCI_COMMAND config space register. Pass test_m=
em
> >                * flag as false.
> >                */
> > -             ret =3D vfio_pci_core_do_io_rw(&nvdev->core_device, false=
,
> > -                                          nvdev->resmem.ioaddr,
> > -                                          (char __user *)buf, pos, mem=
_count,
> > -                                          0, 0, true, VFIO_PCI_IO_WIDT=
H_8);
> > +             done =3D vfio_pci_core_do_io_rw(&nvdev->core_device, fals=
e,
> > +                                           nvdev->resmem.ioaddr,
> > +                                           (char __user *)buf, pos, me=
m_count,
> > +                                           0, 0, true, VFIO_PCI_IO_WID=
TH_8);
> > +             if (done < 0)
> > +                     ret =3D done;
> >       }
> >
> >       return ret;

