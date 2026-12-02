Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7F4606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=X4tWP6/l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DDF410FFFF;
	Wed,  2 Dec 2026 09:32:06 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012021.outbound.protection.outlook.com [52.101.53.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3BB610FFFF;
 Wed,  2 Dec 2026 09:31:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YYBjDipc4qaSLEJuA1Ajtg8/uxRKSIdFHd1BwTR9g6BIlrHu0syeNAkQcbM3EbhUjTudN0AEVkJzFAGPp5Oq9c+dWfi1J0tHaZq0LmT1Px6dzDoQXckq1KwKuaE6uJau/x5LC8CVVu0dY0KgubLWqsvhBp4I40IC9CbUxy15F9jIHHK5oeIm+6+PttcUDSrmkloZC53iC6SjYh/YyJyHB7jbM2cv77lmiMAAlOeabepHBRQdiye5YifXSowXK31+9sPQUPJ2w7jESO9oOhGq7h69Y52t4w3jZEiX9ccpnBJcO6ZZlTMmhDoSsdD/0O78GHB88XJCGlV/6p34VmRyhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PWpI6F5FwVkV3rxmc16KfuQMIwThfD3K26lqeVHUiyE=;
 b=RAYWOShFFa6kq1f7R1TCEhJZOFzMEWq4lOA7EAF7QTtxr/sipIy4KUsJPYoGOgcsfP1VQQeXPdTMXvRUNlwf4zHa7A2d+I+UtRIbCyZ7J+VG3XqpycQOnXC96NGigh+ZgJQUltCfqLu0E+ASidY+gkFFcAViMh4Fctu1yK/FSefgzh33N8PI2ZZPN0ULw6ZF3MrL5dYeGMgBGraSaGDOSwchO+hw0utD4s6xWk+kbDNG32gt9lt0udGj89v7XV5USE+Bi7jD7KcF/dMTlau61tIrwQfSUtzn0JGojRrULeHjlCmy8aG277PjCQXSBucwgMXxqRgQ0DqXsWYZEj4DCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PWpI6F5FwVkV3rxmc16KfuQMIwThfD3K26lqeVHUiyE=;
 b=X4tWP6/lQSa5SmWTz/+1srbaWsGcdglUreC6UwbDw6l2x7lNoFBqo8RHT2RYrQzKXJ/GNZUpj3lWfEZclfcz63J7ZZC6hUIaAaNrlYOOrVbFpCRoJOiEWCWd/FuSTOa16h3AKfzPWUgHSa5R4ptSxijmxbEw5QpuYfmnRQvP1o68CxKVikiq+JJWGCPZBXzuSGQPq/ROnvmWCMaNZm6Liq26AHHDE5kn/hnho3ttr+GIHbAfTaxDotAXhG7eU+dGknR8JKmERQOLdOUEH07NLtQiNN4qNWv0A2FniEiM8ki46zwd/BWPUXRXq2GyOpWuGlQ9oy/rSygS3NxkItKefw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 LV0PR12MB008041.namprd12.prod.outlook.com (2603:10b6:408:3f0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 09:31:56 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:31:55 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 18:31:52 +0900
Message-Id: <DNA559S0TULA.2EICEY634FSL5@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 14/14] gpu: nova-core: gsp: add the load-and-execute
 event dispatcher
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-14-cb94f87b5674@nvidia.com>
 <DN9HT6B0MZEZ.CMX0TSZ161VO@nvidia.com>
In-Reply-To: <DN9HT6B0MZEZ.CMX0TSZ161VO@nvidia.com>
X-ClientProxiedBy: TY6P286CA0025.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b9::6) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|LV0PR12MB008041:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f4fa7ce-32ba-4b90-ccf5-08df50571b09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|4143699003|22082099003|261009221227099003|261009223027099003|18002099003|6133799003|3023799007|10067099003|56012099006|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: CBVVgoUsM0yocpySfMTNwNrhCz2gwii0wJ5XrCkiv9zbUzFxcdy8hF/wjQCTjg7AnKt6/YrzEHKEeMWJcQv0lN+84VGbRBVBRM/OfsDdufazSOJyfgTFUS4dvLGQ6Sy/s2N6P8xxaZ6qooP01R3DhWBtZNRgsei4HLsVAmUL4pWpUvckjO/qzpBO/bDmbefc9QLrQHS1cn8w1w1XYGfRBvr1aLSB9+fhbCMyF1pAzNH7BiXBZw0EmGtnvBFGeX7lnCfJs1cMC7vrz9utvhy19rBZFL6SkBBVxyrTIEOxJzvY3ctN3XDqaI9p296Kk708oKwP37kI3Ns3TtC6ALksymiUW++znl/+d892fUPMkKP01lCBlhoM8uaaDr/j5yNzGMea+mRpXW8d+VvBQIml1BNnFgx0Zwvwdsaf1lqez0/cNAU+BLjU0N0NXEO1whqjZP2D2UiUHQiIoL0UVwb5W0CPHqpC5O/+YIUBb2m3oSRIzTYHcfmfcFDIIuBHWrweTFqAkm8GLCtFz+RSc8TyrI6nKD5F+NGRRu7RYl7NvZh7rCVENqr+Q8LakZH2DKIx+cszBrLZTWmYBgDX46gf9UKEPxY4LJ8UHi//12dlJXmJYu2lpaSf4bNygwIRS0jfSAs9+xt1tcQhRmV4Dx5tztOiVIwC10u6dP/Ms8tCgto=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(261009221227099003)(261009223027099003)(18002099003)(6133799003)(3023799007)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZXhPd3JBTmJ0T2UxSlhMRjBsV0FtOXZwbUt1bHhaVUlHYWxVMHp3WjNqTTRu?=
 =?utf-8?B?dkswK2h6Tk9tSXFKWE1RQjZQMFZuM241eEF4K29Dek9UaFo0RUNKNDZpd1NJ?=
 =?utf-8?B?ckN2Q2h3SHRWRkJ6M3lIMkYrM1ZvakdMZ1doWENZeXNmOTU0VEQ1NTVUaEQr?=
 =?utf-8?B?WHdZNzBQOEMzdFRZVnN6SlZlTHN1R3B2VEZQajJIUlJtMzhEeWhCWjJKV2Qv?=
 =?utf-8?B?Mk1lOXljdkY5NkxlK01UR25ISEh6YlIrcHFZcGgzSFltdFgwNWhSaEJEUFpR?=
 =?utf-8?B?cE5pcXFKdjVLODdmNVFWOGgranpnSm1Tc0ZsN2JwWStJTzBPVVRreDluazBS?=
 =?utf-8?B?Y0FSQXRVWnR6S1FkVDJXNVlxSWdsaWdTRVhVN0NyNGpnbGFjOW9IdVNJRUtI?=
 =?utf-8?B?LzBwM25QOG9JMDVZZHFyVmN2eVFFVkFJZ3lZTUx2R3plV3R5MFhhUDRFRCtO?=
 =?utf-8?B?TlNLVVhoSEw0TnhJSTErLzU3ZGQzTTdwZUJYOUUyeXVVYytmdWJiTWtjaUlk?=
 =?utf-8?B?REF0QzlUZjFOUzl2dW9RbzF0ZDJKUHZGSUxQU2pGNWlFYUYySklwc3pyeXZk?=
 =?utf-8?B?Q20vQjdFKzgrQkRYMnV6cTl4MDZkOXNkOW0vWHUwMER2N0pOemgxWFNzalhL?=
 =?utf-8?B?N3YwakhIcFI0ZDNxTHdsSVFIdTVrc01CUE9ZYWVjRWR5eTl2OGcvM1hqVnVF?=
 =?utf-8?B?d0JYcmdZTUk0RVdVR0VGdEdwazd3TkJ2aU9SaG00TTcxN1NzRTI2RzZLQksz?=
 =?utf-8?B?VEZ6VlFWY0dadU45MnpzdG1MaHZURnFQTUh3TDVZTm5xaFZ3cmJ1OVRLRm1L?=
 =?utf-8?B?aC9vWm02djJ3VVdsQ3NocFBXZFZERkJNbVJTYUtEVVc1NDNNMVE5SjBXN29G?=
 =?utf-8?B?c2l1TGlnSmRjQXgxL1lLNURpQnl2TlRuejY1K2NoSk1LaUFIaVllZytSeTR4?=
 =?utf-8?B?UFY4L28yTFRUYm5jdkpNdEpYOGFmOXgvRlF3OHQzVTBzcUdnakRvT1A3N1c2?=
 =?utf-8?B?N2JyeSs2NDA3c1VnbUlPQkxQTEN5eS9uU3p2S2JDNUlFTVVXdkh4TkIrQ1dJ?=
 =?utf-8?B?UVpwaVplaUVlOU9sNDBEVXQzQjZiZFNQRTFmMGpwcTAzUmx2dFpjYXRwK0I2?=
 =?utf-8?B?TUZVU3pOem51M0pmR2ZoWk5YQVVaSFlGOStRTElWeFIvWmFIaHYvRXhhL2Uw?=
 =?utf-8?B?UHorWFJxRFVUZUNPL1EzUkg2cnMyYTd5dDljMHdrSldhb0hqVVdkZHBhRDRM?=
 =?utf-8?B?dW5aY3dReS9aaVAyYVVVN1F2WmRLckRDQ0FhaUpDTkRPcm1uM3pRQkVFSHJr?=
 =?utf-8?B?MVZ0UHRHY3hOaWNEcXFoN1B2T2VvK0x1eDkvZTBVamtjRzZjNUZtY0kwL1li?=
 =?utf-8?B?RWRQRDFXMlpoM2Znc1UvS2hWejlmc2cxcHVuWHdNaDlOVndCRm51ZkpVNjNE?=
 =?utf-8?B?ZlY4S1Q1MndNZm5URUZtTE5YUlRmRzMzVTU4d2J5TTFScGJvaG1XRnpTbjZy?=
 =?utf-8?B?N1dMTUVlSTZLMzdRTFQvZVUzQ21hQlNveEIzVUdxZ255Q3VFcWtRM1hQelBk?=
 =?utf-8?B?SkNoM3ZDQ0NHeTB2ZVROQWVtZ09EREJ4TE9YVHBvaFhjMmI3clhEZnBKK0NZ?=
 =?utf-8?B?b0ZaMCthOFJoMDJOeFV2N2ZJSmozUU5taVB4R3dGSmJSaEU0OXowdzN2QXUr?=
 =?utf-8?B?cFVDN0lqblNacExMUXVVZnRQekxoS3YwRkVFUUdtMEx5UmdnUW9GTzRzWnhs?=
 =?utf-8?B?TGdudFViOFBJTStQY1pRcDY1aVg3dGgrUSt6S2JKbVRQeUIwck8rQ3hZMk52?=
 =?utf-8?B?N05ETWMrNEZqMTdPL3g2ekV4Q1llenlwa3pteFRyKzF6VDRlL2FKTExkZi9s?=
 =?utf-8?B?Zm5DSjhUa01uRkhocjdqQStNcERtSzg2YTRXTSt3dk9sL0ZCamE2SnB2bGtJ?=
 =?utf-8?B?aEUxcU9kU2pCT1RsQk5HbUw3ZjVoRTIxVkFXbWV0VzdjQ2taWjhaUlZPbmF2?=
 =?utf-8?B?eWNXRFY0VHJVTGJBejJNbGM5TEoxb2VGNEFGU3hWZmIzNTNwUVZJVXA1TnFO?=
 =?utf-8?B?T0dYZVlaeXhWZittVHJhS2VsY0xSN3pwZVdwQ2lxS1Q4MDNBNTZTSUxZS2NQ?=
 =?utf-8?B?VEVEYjMzTDhZTzJmdHFKSUc0TllYWEdaREluZFdHc1A1d3RUZmRYSDZYTGo4?=
 =?utf-8?B?YlQ3blpqVXJsRHYreDZuRDYvQUkwallTRnRkQ0t6WFNEbXdpZFdqVG9lOVk5?=
 =?utf-8?B?aVJaUFc2b0lTemd1ZUtwYWtyTmZFakc2WmxPMzRJdzBBV2ZRYzhlOElIWStY?=
 =?utf-8?B?dkRwTTFzRDJDdHJYRHpnUllhTzlCWXlVb1RlU3pJU3ZMbGJHQUU4c3JCdXQ5?=
 =?utf-8?Q?PUo6vvrLFpk+fpt6sZ0Iwqp9+MO8A6hHfoFiP5D/Dq0c4?=
X-MS-Exchange-AntiSpam-MessageData-1: EjoXcsTdO/4R+A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f4fa7ce-32ba-4b90-ccf5-08df50571b09
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:31:55.8028 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ju4uGV28blyX49P3WGwHvWlUOOPNMateFzkNLoEiQusSRTuvABLmF+NAe8K4T89kbVajfSw6DWKNtdEhRyKEPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB008041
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 12:14 AM JST, Alexandre Courbot wrote:

[...]

>> +        result
>> +            .and_then(|mbox0| {
>> +                if mbox0 =3D=3D FLCN_ERR_BINARY_NOT_STARTED {
>> +                    dev_err!(
>> +                        dev,
>> +                        "Binary of load-and-execute event {:?} did not =
start\n",
>> +                        id
>> +                    );
>
> Shouldn't we return an error if the binary hasn't been started at all?

Yes I reckon.

>
> I'd suggest to apply this, then the r000 switch series can be simplified
> some more.
>
> diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-co=
re/gsp/load_exec.rs
> index 374e851d2b60..1ecf4e4dd5e3 100644
> --- a/drivers/gpu/nova-core/gsp/load_exec.rs
> +++ b/drivers/gpu/nova-core/gsp/load_exec.rs
> @@ -120,10 +120,9 @@ impl GspBootContext<'_, '_> {
>      /// Runs the handler of the load-and-execute event `event`.
>      ///
>      /// The command ID of `event` selects the handler, and the payload o=
f `event`
> -    /// holds the parameters of that handler. `bootloader` is the generi=
c falcon
> -    /// bootloader, which the handler of a `GMCAPI_CMD_EXEC_GENERIC_BOOT=
LOADER`
> -    /// event requires. Each handler is followed by [`resume_gsp_rm`], w=
hich
> -    /// receives `libos_dma_address` and `bootloader_app_version`.
> +    /// holds the parameters of that handler. Each handler is followed b=
y
> +    /// [`resume_gsp_rm`], which receives `libos_dma_address` and
> +    /// `bootloader_app_version`.
>      ///
>      /// # Errors
>      ///
> @@ -136,7 +135,6 @@ impl GspBootContext<'_, '_> {
>      #[expect(dead_code)]
>      pub(super) fn handle_load_exec_event(
>          &self,
> -        bootloader: Option<&GenericBootloader>,
>          libos_dma_address: DmaAddress,
>          bootloader_app_version: u32,
>          event: &GmcMessage<'_>,
> @@ -150,7 +148,7 @@ pub(super) fn handle_load_exec_event(
>              Ok(id @ GmcCommandId::ExecGenericBootloader) =3D> (
>                  id,
>                  GenericBootloaderParams::read(&mut payload)
> -                    .and_then(|params| self.handle_generic_bootloader(bo=
otloader, &params)),
> +                    .and_then(|params| self.handle_generic_bootloader(&p=
arams)),
>              ),
>              Ok(id @ GmcCommandId::ExecHsBinary) =3D> (
>                  id,

Will do!
