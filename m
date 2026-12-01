Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B62E606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MVO7G1Ra
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 771C010E4E0;
	Tue,  1 Dec 2026 14:52:41 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010054.outbound.protection.outlook.com
 [52.101.193.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9323A10E4E0
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:52:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gm8Pxl8r+A+qTyAoUvh/w72bePVUGYUW7lWNyuV5y/t6hwOBINfal3isqG+cLKGSG6EWB46BMbSx0fh29T9Uy344m6+tNIrhGn2ki1VXpZWUr3lqC+fGO95CO6n6jAgtOcRQav5D3j8IdqYif63JU/EmorTAEew7jD/TfuEnWhVp6ZwVx00j6igNl3m7P0B1TvQrj/EmF/Uy3VgcAG/A/deb8PQVslWMOCXUE8pOM7ZKgpGyuV4bAvp2kkQy/G4XfORSYmAoNpyvtBLDcCOqdlv1ionfUOSHV3Xs+2cC/fpN2V4lG9kzjOQQLvAK2uTlVoznGO72vIt8rh2bvH4pww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+5G54eF1oN3Hqrvk8O/L+0Os4Nr5B8CUB2q/yEXBm4Q=;
 b=Nno42sUbQ24f6NsVWpW9IzigwqsvyxReb57xNFHT8A9DTMnmyMngbywRgqH3zMVerKTimKl12zKhjRukUuLELp6ogMwy0dBiziYDRaH0y7DrIAxo/cCCUEg118pYkR5v53H/7m96bLzVK0um5+EQuDabNaIGfSLbB+mdloYe2iG7wCVbg3eizz3Qx4K4AqC8tWJE+xq6D2zvODNX2kZ36Jo3wzyI1SeJ5NChI8SGZuRcOqde4F1N/qBA9E3lVYtJ0bQKJfx+V6QOnfSK9pWR/vZ72gFRqEN52h03K7MaDZLVAVcBqw2Wf5kBJyyBvb2907AN0iLW1bgTpScQa43rZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+5G54eF1oN3Hqrvk8O/L+0Os4Nr5B8CUB2q/yEXBm4Q=;
 b=MVO7G1Ra1qKUFZtDKqKnMxVD8M6o9W4DyVUe+0JmUtWSCkynOF97zWJMBq0f93Ajmf9feuNvurnxZtXEcrNJ64nlbQyJsGYQcKr4l2UbsrCmmBNtlkmQYtzZiYwAcFnOfLcMIaI1KHQuDzcXeQ7iRdqTi41i9DejEXsApC0ubBs=
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::7) by SJ5PPFC41ACEE7B.namprd12.prod.outlook.com
 (2603:10b6:a0f:fc02::9a0) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 14:52:31 +0000
Received: from CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74]) by CHAPR12MB999247.namprd12.prod.outlook.com
 ([fe80::d727:e84d:1883:b74%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 14:52:30 +0000
From: "Francis, David" <David.Francis@amd.com>
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
CC: "Koenig, Christian" <Christian.Koenig@amd.com>, Simona Vetter
 <simona.vetter@ffwll.ch>
Subject: Re: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE
Thread-Topic: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE
Thread-Index: AQHdc4ALFh4U4eHTfk670G3ML3Xydbcwf+EAgABHKBOAF5jQDg==
Date: Tue, 1 Dec 2026 14:52:30 +0000
Message-ID: <CHAPR12MB99924780EBEFFD3EE8F93CA2C4EF4D2@CHAPR12MB999247.namprd12.prod.outlook.com>
References: <20261113150226.1123441-1-David.Francis@amd.com>
 <bd8a53b4-c35a-43ae-b279-2d998df42256@igalia.com>
 <CHAPR12MB99924740C50D3C5F02809A4ED6EF7C2@CHAPR12MB999247.namprd12.prod.outlook.com>
In-Reply-To: <CHAPR12MB99924740C50D3C5F02809A4ED6EF7C2@CHAPR12MB999247.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-01T14:52:30.336Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHAPR12MB999247:EE_|SJ5PPFC41ACEE7B:EE_
x-ms-office365-filtering-correlation-id: cf43be37-d57a-4686-87fe-08df4fbab9b6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|261102130727099003|10067099003|56012099006|11063799006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261009221227099003|18002099003|22082099003|4143699003|38070700021|6133799003;
x-microsoft-antispam-message-info: EwOTLkNW0A74kH7tBE1a8qQiHlofNLJmRA5vsb24e+UzABeZ5gAMPDTXzSqNOh4Z080AGxU/M3DOEhDJ2se1tPyH4SYARLpZcPmQUz23HcdU5m9pRICLhZLrMry1ZW7pk78slc6VZgCC2sYMrdB2xILlWO/SLOo5Kq406NzH5NL9JFDzlkOwd8wAx7wZZLMmKXWQW7qQxs6buyJ6HMnOVaZgNMx9OiK6VsMxvwldk2GNhdbLecRKuAH+zEBVb5DsvZNbt2F8g3ufzPIEYAbjrBEA4gb1Fw8hlTlzQBc621V28EyRsiDokMzxU3xQzgiDFB7NEQEZgQ4Q6mblENYUp67hi8FCWflU3T6Tz34YCSKrP/X43u/4Mg7Uii2WCU4lOdN6RVJh6gvdckfzOIf3i8XNCeBtD7mVqyb9O166jt0MfMj6z+PmCC2DFPyHs9wrqOM1Tx6SRLOkIuZe29DhhwR0K90kyS/Hs3RqTUam9SkrfixY4X4yS6ujCSA0Hz/xDWMRVs8x8kfwl/M6HiiMJSLc/HBYOrUus+oykswcQdPO4JljvfpMsnXfYMnejM0a+04tXOCDUSdE0/4AizCXYft33AQdTui3yaeY119rJ3HW4zhJLGy/2li+1mXydx0lWBEuVnb9rYvJY4kqxshGYk45Q03OhB1QKHgh135TIZA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHAPR12MB999247.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(261102130727099003)(10067099003)(56012099006)(11063799006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(4143699003)(38070700021)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eRgSnprDlYk1CtRdwG5hFH8fDADOeqzt9d4ZLqSge/FIL5Nr+cevE9erVnl9?=
 =?us-ascii?Q?FR2VImWr/ditKoQrQJtxSzHELcH0NYHU379fw1IE+rlTP8ANZ32jCcUQcIKl?=
 =?us-ascii?Q?ywQiLkVWi8fKa4m5CRZefsVYsNYdtf07j0T8lT0h9EqUOccgMykm3rDCHVEe?=
 =?us-ascii?Q?YmgLDTpZY3HwDuIYzrNHd9QQs3H6sGByt97iFQocm6BMhcyyAi5SQ48MTHGF?=
 =?us-ascii?Q?XlKbbhazKl+nkEi/dDcMGhF6SFNbkCZS8ibAVVQd+GdxOAQePwvHDbcI4H4y?=
 =?us-ascii?Q?V2Qk/tGTTSdGLxp7SWgeJob1FnePIdaXUSBo0mA23ajB0WzQ1FPmir8Dgwni?=
 =?us-ascii?Q?hMe377WZl00tg9d8Pt7EUsontY2sY4LfHXhq3mBQbN+Z9ZnMSPK812v9pHhM?=
 =?us-ascii?Q?orrhTctmi40zm1kCOpOuEf4i6NZaJJT/cqo97HgatXBb5yeK18TZ6JkO6ZXl?=
 =?us-ascii?Q?KoUqqv6TDNyiUHqJ67kS5O1F/7FLoNLgQV7UrSHQqK+XL/Ng7B8iHGd9yArY?=
 =?us-ascii?Q?d1g6AQzRgHULvZIlWLySgMw3SJdE/LoCQVfLu0Dwa7T+MbEsix9iG1WIifuM?=
 =?us-ascii?Q?BY4oMzU+fOBT+RMouuS2HIF+MSLrjbai/qxHRlrG+bRPAmfLIwYWiVD7Z5nY?=
 =?us-ascii?Q?t2UIrJ0SJteCxhSxcQk14ffDjSZ47pAywmITlNWVWP3MwL06AdMk1JIk1Zke?=
 =?us-ascii?Q?mKDjtBE5qde9IZu6fJS80UVqVKc/HErqO3BNJKElp6Ha8wFKAFabiOX/BSqo?=
 =?us-ascii?Q?oem5GjktgV6pxOqm7YaSHfKifiZzYP97pUViNB/aZo0FUOp+iGeQN1yFD+jU?=
 =?us-ascii?Q?QMzhMuhKnAApSC+yT3TYFxowNDoQKIdz9qS1i6Lc62iG4BN2EIjiN/pefJ/d?=
 =?us-ascii?Q?alE5NlEsC7zkUdZJj+2HI78RFPv3gZdu1vZ3wJ5j52RYNN1xxHoqlUBv4uMx?=
 =?us-ascii?Q?CixWRaxggH0sYFGBdNbXR9+xGKdAcHyo1iMOr9gH14XyKk3R5euVJx+Xo9HK?=
 =?us-ascii?Q?Q+kUQ/ld6O1U8ksB/g8XuIeBsDpa4iX95gOFus+ytejHqoz6Dzu/lk/hJTD+?=
 =?us-ascii?Q?sJnddws+fzReGHaO9jtHWh+QzYhw6sb73GNjnzMUFZuqfnP3GNXg6dD8TFcB?=
 =?us-ascii?Q?Kc2XV763z4GRHq/91+wWOmcZ2ym1boY9onN+nwd1MGxoQ+b/aWbSo3RsI4Sm?=
 =?us-ascii?Q?B1BebNchGx7xKTx44H6xP6jExjTAcNeMnw6toMwHfD50C2bf8rgqdJRgMHO5?=
 =?us-ascii?Q?fg6OASXmx/bseVXoho2ctQcSyyEZOtmN90iL37s41nubSLmTD5v+AalIbhq3?=
 =?us-ascii?Q?pyQCezyax5SmA/NDS7HyA6UWDALEVB8PYK3s9i6noViWdcJIxyJX+sQfpmvj?=
 =?us-ascii?Q?4cJU6IKsLZ2ALnyGzxi17VBFgJGvj77pyFZoICqUf7BqK0+r1n0t7/eQ7nsy?=
 =?us-ascii?Q?g7h1oO7XcvI3YCw9aUoQjQrVkoObuKMz09rrm5MHaZGy8jDLV7IkCVC35+40?=
 =?us-ascii?Q?ltiIAG3g3oWpDowxL4EPDl5XjOKwC8ZFpI+R2tCunqh132HsqBNV1hrc5wk3?=
 =?us-ascii?Q?HW4TgOI3p7bI7u7wh3X+Q1JNVqlqZidbmBEZ0hf5jEaVMgRl5qq8vljtngvh?=
 =?us-ascii?Q?iOLa9tZNIBXRrGv0h3t8wGpOQemF7os3faMmmRlbSfyK8tDJhPF3Vr5u1ICA?=
 =?us-ascii?Q?OSV04AtS1RVketO25l5NdYbJIWjrP0OpYahy8KEjCnyIg54d?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999247.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf43be37-d57a-4686-87fe-08df4fbab9b6
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 14:52:30.7872 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LDnM4lpwOgpBGxCB0ueH2rn1WAisSPuUyFybQsERK/m2Q6vNTZUsFMznDIvmjEJK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFC41ACEE7B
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

IGT tests for this are now merged; these changes pass those tests. If no ob=
jections are raised to these changes, I will merge them.

David Francis

________________________________________
From: Francis, David <David.Francis@amd.com>
Sent: Monday, November 16, 2026 9:30 AM
To: Tvrtko Ursulin; dri-devel@lists.freedesktop.org
Cc: Koenig, Christian; Simona Vetter
Subject: Re: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE

>>        if (ret < 0) {
>>                spin_unlock(&file_priv->table_lock);
>> +             idr_preload_end();
>> +             ret =3D -EBUSY;
>
>I think this should be:
>
>if (ret =3D=3D -ENOSPC)
>        ret =3D -EBUSY;
>
>So -ENOMEM is passed on. With that:
>
>Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
>
>Regards,
>
>Tvrtko

Thank you. Will still hold off on merge until IGT tests are merged.

David

________________________________________
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Sent: Monday, November 16, 2026 5:15 AM
To: Francis, David; dri-devel@lists.freedesktop.org
Cc: Koenig, Christian; Simona Vetter
Subject: Re: [PATCH v4] drm/gem: Fix and enable CHANGE_HANDLE


On 13/11/2026 15:02, David Francis wrote:
> Make the following changes to CHANGE_HANDLE
> - reject new_handle =3D old_handle with -EINVAL
> - idr_preload before idr_alloc
> - reject new_handle =3D 0 with -EINVAL
> and re-enable it.
>
> These changes are prerequisities for the enabling of this ioctl, which wa=
s
> disabled over security concerns and the lack of IGT tests.
>
> For a summary of the saga so far, see
> https://lists.freedesktop.org/archives/dri-devel/2026-June/571890.html
>
> I hope these changes leave the ioctl in a spot where it is safe to
> re-enable. There are now igt tests covering all corner case behaviour
> and race conditions between change_handle and itself, create, free,
> import, and export.
>
> The new_handle =3D 0 and new_handle =3D old_handle corner cases
> are now -EINVAL as recommended; these are covered in the igt tests.
>
> idr_preload is now correctly called before idr_alloc.
>
> And the new handle being taken is now EBUSY instead of ENOENT.
>
> With these changes the TODO can be removed and the ioctl can be
> re-enabled.
>
> Accompanying IGT patch on igt-dev (currently at v4) is
> tests/intel: Add edge case and race condition tests for GEM_CHANGE_HANDLE
>
> v2: new_handle =3D old_handle is EINVAL
> v3: More detailed commit message and some cleanup
> v4: New handle taken is now EBUSY instead of ENOSPC
>
> cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> cc: Christian Koenig <christian.koenig@amd.com>
> cc: Simona Vetter <simona.vetter@ffwll.ch>
> Signed-off-by: David Francis <David.Francis@amd.com>
> ---
>   drivers/gpu/drm/drm_gem.c   | 33 ++++++++++++---------------------
>   drivers/gpu/drm/drm_ioctl.c |  3 +--
>   2 files changed, 13 insertions(+), 23 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_gem.c b/drivers/gpu/drm/drm_gem.c
> index 6a86bd2a0343..0c64170f7d61 100644
> --- a/drivers/gpu/drm/drm_gem.c
> +++ b/drivers/gpu/drm/drm_gem.c
> @@ -1018,44 +1018,33 @@ drm_gem_open_ioctl(struct drm_device *dev, void *=
data,
>       return ret;
>   }
>
> -/*
> - * This ioctl is disabled for security reasons but also it failed
> - * to follow process in terms of adding testing in igt and verifying
> - * all the corner cases which made fixing security bugs in it even
> - * harder than necessary.
> - *
> - * To re-enable this ioctl
> - * 1. land working IGT tests in igt-gpu-tools that cover
> - *    all corner cases and race conditions.
> - * 2. handle idr_preload
> - * 3. handle =3D=3D 0
> - * 4. handle =3D=3D new_handle semantics definition.
> - */
>   int drm_gem_change_handle_ioctl(struct drm_device *dev, void *data,
>                               struct drm_file *file_priv)
>   {
>       struct drm_gem_change_handle *args =3D data;
>       struct drm_gem_object *obj;
> -     int new_handle, ret;
> +     int ret;
> +     u32 new_handle;
>
>       if (!drm_core_check_feature(dev, DRIVER_GEM))
>               return -EOPNOTSUPP;
>
> -     /* idr_alloc() limitation. */
> -     if (args->new_handle > INT_MAX)
> -             return -EINVAL;
>       new_handle =3D args->new_handle;
>
> -     if (args->handle =3D=3D new_handle)
> -             return 0;
> +     if (new_handle =3D=3D 0 || new_handle > INT_MAX ||
> +         args->handle =3D=3D new_handle)
> +             return -EINVAL;
>
>       mutex_lock(&file_priv->prime.lock);
> +     idr_preload(GFP_KERNEL);
>       spin_lock(&file_priv->table_lock);
> -     ret =3D idr_alloc(&file_priv->object_idr, NULL, new_handle, new_han=
dle + 1,
> -                     GFP_NOWAIT);
> +     ret =3D idr_alloc(&file_priv->object_idr, NULL, new_handle,
> +                     new_handle + 1, GFP_NOWAIT);
>
>       if (ret < 0) {
>               spin_unlock(&file_priv->table_lock);
> +             idr_preload_end();
> +             ret =3D -EBUSY;

I think this should be:

if (ret =3D=3D -ENOSPC)
        ret =3D -EBUSY;

So -ENOMEM is passed on. With that:

Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

Regards,

Tvrtko

>               goto out_unlock;
>       }
>
> @@ -1063,10 +1052,12 @@ int drm_gem_change_handle_ioctl(struct drm_device=
 *dev, void *data,
>       if (IS_ERR_OR_NULL(obj)) {
>               idr_remove(&file_priv->object_idr, new_handle);
>               spin_unlock(&file_priv->table_lock);
> +             idr_preload_end();
>               ret =3D -ENOENT;
>               goto out_unlock;
>       }
>       spin_unlock(&file_priv->table_lock);
> +     idr_preload_end();
>
>       if (obj->dma_buf) {
>               ret =3D drm_prime_add_buf_handle(&file_priv->prime, obj->dm=
a_buf,
> diff --git a/drivers/gpu/drm/drm_ioctl.c b/drivers/gpu/drm/drm_ioctl.c
> index e2df4becce62..ff193155129e 100644
> --- a/drivers/gpu/drm/drm_ioctl.c
> +++ b/drivers/gpu/drm/drm_ioctl.c
> @@ -660,8 +660,7 @@ static const struct drm_ioctl_desc drm_ioctls[] =3D {
>       DRM_IOCTL_DEF(DRM_IOCTL_GEM_CLOSE, drm_gem_close_ioctl, DRM_RENDER_=
ALLOW),
>       DRM_IOCTL_DEF(DRM_IOCTL_GEM_FLINK, drm_gem_flink_ioctl, DRM_AUTH),
>       DRM_IOCTL_DEF(DRM_IOCTL_GEM_OPEN, drm_gem_open_ioctl, DRM_AUTH),
> -     /* see drm_gem.c:drm_gem_change_handle_ioctl for why this is invali=
d */
> -     DRM_IOCTL_DEF(DRM_IOCTL_GEM_CHANGE_HANDLE, drm_invalid_op, DRM_REND=
ER_ALLOW),
> +     DRM_IOCTL_DEF(DRM_IOCTL_GEM_CHANGE_HANDLE, drm_gem_change_handle_io=
ctl, DRM_RENDER_ALLOW),
>
>       DRM_IOCTL_DEF(DRM_IOCTL_MODE_GETRESOURCES, drm_mode_getresources, 0=
),
>

