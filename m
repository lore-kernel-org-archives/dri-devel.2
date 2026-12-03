Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8F5606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R1mQNg9q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B22410E101;
	Thu,  3 Dec 2026 04:51:29 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24BCA10E101
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 04:51:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u7f/bA8LK20DuB5M3AGAaS33XlXIHF55ypjkzrINg9Qjw3LDURj0hoEz7m2/JuRmDYmOntD1JcFAQYN1+rgS7+xlj6KWM1q4EZ/GS/YgvL9Ug6cJR3IBCQygFHESVuSFw/cBwz7OSErOJ2M3BnNzx3fRvsLYrEUC4IEYCZq2tbE4/Zw0CKP9DNZWb+R3RS/2EzzT8ouDCVWMb4LF9eLm10VHNKETj3O+OzeqickhX5sWwDcv15hh83399lVMfdLK5zbR8/OoNZpUBhvMFd4Ynkz2VhX9LRKeEoWDUUgW0NiN5yw7ivmdWJ7yHhwaMQSKssmQc7SYFf+71BclRA3eAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b4TD9yBQcrYZQrIGSwzEh52wXucHiUjKclBN6ZXh9tA=;
 b=KjGTZhDB9wI8sZ+FM7T7NkIzzw+YmBtiSKbkfaS84/cT2+h/j3MyhFV7H17+qHLRzEJOn2mamZ5UEGVecQ7A1JZBxtgCTw0/wdeEIoNd1UoGl4N/VfPkljXvcIsdJ0Ov/uCmGdEqysbk9p9nvga/GeHLkm2gTlkexSC8FTBtPV9GMXXHdkbryoXMjN/JD1nqIf6f0vMxX7Qy9KNDbhL0gMrkZnyJ8c+rfubJJys4tN/gwJvJxhlxxKlLVbLwZ0OC42ycZN5VA9ZvC8xK/TgRFRyQck3xtKY1qzJOXkGcGPEE73ehX8pAJqjHT3m67KS41UZ028xjeW3hZP3Vq6zB4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b4TD9yBQcrYZQrIGSwzEh52wXucHiUjKclBN6ZXh9tA=;
 b=R1mQNg9qB26yixXnIkJeP3Pmm6wSkzpvEmOZ8SjPtWivg06NVndJ7H94urVUYK4zkM5vXI6qxCHGE8QSIca6D7/sT3ZRjml7hNFMBx0OAr8skIj/pijx0XN/xxHMIEw9TaleVe/IpnbfkX9XTvrX9rUqkGtOscjWBiOi7iehZ2vcqMcL4y/K1Tdgasy82V86uKLSHaIp+pZOAnKyBCwkQGTQBwoM3QI8loLxCzbSMzjVTFsjtUjGcXpSVVqAI192KmnyTp595jQBeD5m58QkzvXFuTaWBcGOy/a7d0m9TSctOidGqBACSh69xeo9Ao8DWcGS0XWrb6M8waoHk7tbNA==
Received: from IA1PR12MB9030.namprd12.prod.outlook.com (2603:10b6:208:3f2::22)
 by PH7PR12MB6956.namprd12.prod.outlook.com (2603:10b6:510:1b9::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 04:51:20 +0000
Received: from IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2]) by IA1PR12MB9030.namprd12.prod.outlook.com
 ([fe80::2c1d:ed27:b53a:97d2%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 04:51:19 +0000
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
Subject: RE: [PATCH 2/5] vfio/virtio: Release vfio-pci-core state when legacy
 I/O setup fails
Thread-Topic: [PATCH 2/5] vfio/virtio: Release vfio-pci-core state when legacy
 I/O setup fails
Thread-Index: AQHdgkA7ufd5HhsaQEO5IW1K65tqtrdKYqGAgABaN4A=
Date: Thu, 3 Dec 2026 04:51:19 +0000
Message-ID: <IA1PR12MB9030BE5A0CF9ECC0BE8B658BBD4B2@IA1PR12MB9030.namprd12.prod.outlook.com>
References: <20261202093250.1683744-1-mhonap@nvidia.com>
 <20261202093250.1683744-3-mhonap@nvidia.com>
 <20261202161923.71db314d@shazbot.org>
In-Reply-To: <20261202161923.71db314d@shazbot.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB9030:EE_|PH7PR12MB6956:EE_
x-ms-office365-filtering-correlation-id: 11b89cb0-a909-4cad-88d3-08df50f9127a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: MVPVdXwgUfjIecB1gHR9mDPqCA9X6Cq4NiCxFylZKFr7LQZIl1mPk/f5wdfYQXa9veDEal3cF44pALVAKA61CSQSHCz22e/cA/hvK+83k7svNMg89bLljUE+CWODWDrtVSW9+uuaNMmJvEZxU5r9Mf5HIpEueOpvykOUVhf5LLbFvoVWZvxDoEQTF++L/eVs+lfw8B7fOZFufUeWnKoOcKsyUGobw+f2WFlHtjwmvLPrcW4FFRMh+U7xCsHx18hGEQqLOT+b75+cLz5pFn73RwVsOKZUx6fDXXPmCmP00QzZUi0X2As4S79wcxx9//+8h8OjkUXl/IVQehSz98fEIK0CcFQUbUVDezyq2M93h6kurlobYoA1mUFss/62hqat0mQpDwljmOMo2j5mj/PTudie78XLxO8wRiLOch/qegPHg9QDiuYijTCc6T+EMUm/rba3iIOsWRaWNTe7moefsWNObrv3ljfVWg2maryyFvxVxrbtROKl6WpfZDBeTuY8mgXSlJnTab+DCDfs/07UFduWKWvJM/2DXAEU73734wbDx7bDO/yUsqjYuOZx4M9WZwv46p8A3TNMlUijkrw3tWa4WbK+SYJ3qvZAHGqyaFwuLfk6jumYybfgnQigrhXFQ8EHjy3QQNVNJgbxqfXW+wpO1aTayF4N1Xuv8e/YEmp6MsFW1dyIR7qxWSKQEMAHbMsc4fgJ9VAfrAhDonL1bsKszZE1DNhqRuE+TbuMBnY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB9030.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?jDlUXThm9KgFus8seTaDmKsE52xKzlJUWF47LxMSCoIeK6L/sk0oJpkixcGg?=
 =?us-ascii?Q?GbjN+buSHfBIDVXXj4nIfFwJVzq7dOgOtIiBYe/SVoo4tV7HK8tUNtE/lZJg?=
 =?us-ascii?Q?FfabE30yZPXQx3fZ/IJdWBkAsXWiZJh3+22pIiZDLYNCHiViLw8w0G89u+z9?=
 =?us-ascii?Q?ibehFXuTD3Rof/ATXN/+OA3R2B+4aVM8KLQyiadtqAM+i96D6arhyqTtxQ1a?=
 =?us-ascii?Q?ccSULhXx5bKre3sc6L5l8x3sKTh2CVKpE5+NEsHIhLqRwvzkQUmnVo0DvEab?=
 =?us-ascii?Q?Ml8H2KAuOp+NPep4+UX0AhpDLv3sYBVuz+HlcA0SXOfMTd3Te99jkfm4sGYR?=
 =?us-ascii?Q?BVIQdzPSXUldyace4ZzcGvoZWenTwGLLsHYoLtP3RD4MKoTJeOpWXDr+Nm67?=
 =?us-ascii?Q?T7aVtQwTbuuAadLMq3tSngvw5N1eDKAM3/IFzSab8dmczMqeHe5vbao9L+8h?=
 =?us-ascii?Q?rFtm5v9ol35iUnjoNKdGw1rh4q0kjI+zbkKGMXG71N2OjGWHAPLRNf2B07pn?=
 =?us-ascii?Q?fdL083y3fEgBl6AoJnK+2ndrCiAVPplguiFffu3o4RTr5JFxhU7SUHjM2Q00?=
 =?us-ascii?Q?eoF5PCH6x/Y4shbrrAZ/+7bK9UIjCkJscJVmIVW0c+oVMsd/yCFfs9DRWd8D?=
 =?us-ascii?Q?U57sRb82psYp7Jtr/FTOvKsHHnWA1XNAqKfhLEdEg/ZEC5egPgDDDdjhjKFX?=
 =?us-ascii?Q?c45rQN3kPuWFPjiJr/5tX0/Nl4ahqhIZGlOtoJvRc2QpMgJT+g8c9Y4RwfJh?=
 =?us-ascii?Q?fCwf+uXR6TCon32FWTG1qpWMMm5cnjsKdkIM4FBRlT6EhzBDDKlWVMMVrdMf?=
 =?us-ascii?Q?j5UiT+KvlOtXcB+Qjd6iBf+cgWwhLlx9JjAjnEDqA/c/R0RPJQJlaEojBP8v?=
 =?us-ascii?Q?QzgNORS9jyajwHMbrZQvK0XcWQ5HblIp+JAx6UT0lAv+mrijdHEskdv7pn+K?=
 =?us-ascii?Q?2e5TAYHkIqU6b4MZHJc4G574Od6hM479/KhR4iSiOhSUsyDnWj9xAEkEj+JQ?=
 =?us-ascii?Q?5cqw5V1/HjkDuaV9G7mWzYCluXJ+Kqr9ddCBW3YssLi/RQCQiLXZpG3SRcoG?=
 =?us-ascii?Q?/8g6Zlnsc4abJXDu93HRCsqlkI90V6lEud3Skmmv+btqlaKyUOJxViiXD0Ad?=
 =?us-ascii?Q?iTN9Tr/4nFWCP9n354HNfDifgDzAlULxyORaUf5AMZ//ToIy2IjvHNNJ7KQL?=
 =?us-ascii?Q?kSgOaR4MYtB8AhjpD6bPm5yhHy7aFZjyffFM+DfVKV3zctji88xXeanFKHF+?=
 =?us-ascii?Q?6mnVKr+dRB1NK5+6tCdluEoZLZfebtqySKaPuT9kfpckm9XXWLD3zUjeq2Td?=
 =?us-ascii?Q?4JQOyrEGly6X23u0LaoChAJvR4qtNfprdia2hfYghaa3n00/I1S7emGKuDXT?=
 =?us-ascii?Q?MZP7xlEKCJY03TO1fGqsW4rgr6gVD1Syh4B7PtAsppmrJM4ZgFunxA+PooxL?=
 =?us-ascii?Q?tPGNb9BAyU5kufEAHHdV5/OWafHfNnpqgr2I67cRIhWGDZcWflzz43P1fpMS?=
 =?us-ascii?Q?8toXrUaQt2//qAkP1rGIwcPjHDtxiLgfJfeY9i4LVelva876hEYdv3iZ3y76?=
 =?us-ascii?Q?kyMeb9B2QZo5NcbJIseIULyIHqsNw3feq7X2f+szxaApsop5EmiZwFzPOv/D?=
 =?us-ascii?Q?Jm4g3JWjgLUP9FjzX5z4BQ2h5vKOLdZaFLlkHFGwU3Wf6fPPHzdi3y3OUbu5?=
 =?us-ascii?Q?9OuIBhj1VbiMJ868nlCGulg3+tW0laSHxcRd1PhPV3JQlaVc?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9030.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11b89cb0-a909-4cad-88d3-08df50f9127a
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 04:51:19.6189 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2OC0Yhh2WZk2iisFjC/Pb4UiudY6ybO9N7ZAWnUQ6tpj4Kt2zq0mYCwzWAIk1cdD6n8JGjw+9IXeOVDW+wBn0g==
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
> Subject: Re: [PATCH 2/5] vfio/virtio: Release vfio-pci-core state when le=
gacy I/O
> setup fails
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> On Wed, 2 Dec 2026 15:02:47 +0530
> <mhonap@nvidia.com> wrote:
>=20
> > From: Manish Honap <mhonap@nvidia.com>
> >
> > virtiovf_pci_init_device() returns the error of
> > virtiovf_init_legacy_io() without undoing vfio_pci_core_init_dev().
> > vfio_init_device() does not call .release when .init fails, so the
> > state vfio_pci_core_init_dev() set up is not released.
> >
> > Today that state needs no freeing. vfio_pci_core_init_dev() is about
> > to allocate an excluded-range entry for the MSI-X table, which would
> > leak on this path. Call vfio_pci_core_release_dev() when
> > virtiovf_init_legacy_io() fails.
> >
> > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > ---
> >  drivers/vfio/pci/virtio/main.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/vfio/pci/virtio/main.c
> > b/drivers/vfio/pci/virtio/main.c index 123ff5193812..f1ca774889f8
> > 100644
> > --- a/drivers/vfio/pci/virtio/main.c
> > +++ b/drivers/vfio/pci/virtio/main.c
> > @@ -69,7 +69,10 @@ static int virtiovf_pci_init_device(struct vfio_devi=
ce
> *core_vdev)
> >        * The vfio_device_ops.init() callback is set to virtiovf_pci_ini=
t_device()
> >        * only when legacy I/O is supported. Now, let's initialize it.
> >        */
> > -     return virtiovf_init_legacy_io(virtvdev);
> > +     ret =3D virtiovf_init_legacy_io(virtvdev);
> > +     if (ret)
> > +             vfio_pci_core_release_dev(core_vdev);
> > +     return ret;
> >  }
> >  #endif
> >
>=20
> This should be framed as a fix, even without the coming list allocation, =
the
> mutex init vs destroy is unbalanced.  The QAT driver is the only other va=
riant
> driver with failures after
> vfio_pci_core_init_dev() and it correctly calls release.  The bug seems t=
o date
> back to eb61eca0e8c3.
>=20
> Also note that in patch 3, you're introducing a call that can fail at the=
 end of
> vfio_pci_core_init_dev() that also doesn't unwind.  That needs to be fixe=
d
> inside vfio_pci_core_init_dev().  Thanks,

Okay, I will update the series to mention this patch with a Fixes:
I will also update the vfio_pci_core_init_dev to destroy the mutices when M=
SI-X
range add fails.

Thanks,
Manish

>=20
> Alex
