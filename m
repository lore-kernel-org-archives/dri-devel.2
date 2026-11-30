Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8211F606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=khW4Q6wx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E387610E884;
	Mon, 30 Nov 2026 02:39:39 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011071.outbound.protection.outlook.com [40.107.208.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B48210E884;
 Mon, 30 Nov 2026 02:39:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TMhZyteW4KCBbhfRgxYD8jiNYIA9o7KOli7diB+CAZpzH2sU6O0ZMQaQgOlUSKeS/5jNnzVKXboIh6KUdOttFn9igEtMcR7T22+IXeFMF5/hWGo9SB31PUM2Tv034NmM7a/IKx+Sj721gKCxdRWmwbiqECMRoR347VrcbsZibsCz4V2hkbBEpWd7BbAknjFoGkg+Ev3cApzEcfSl80lf/RYI8KR1ZZ9vxau3DY+ywg5Elx+PQ4dAPodS8H+PRRPvqJczYxd4+/D9XNnG8OEwpAB4I/RUqitHZxE8lCS7C4pmEKaaQU+CkWd9AId3eNCq5NleHhcl5Uk9F9dbElmaSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1wrXvXQHPVsPdAqpI/hfjgPux6ar1mDRosglCMW6b38=;
 b=wJmFgLrpHbRGYUThYOPLzbobWQyTUJN/Vmu+xQpqjrBwlTU0yaimADEhMsl919yafRUs7wUa2sANVseItDNpDERZ6N7Bo6deDyWNgsjhlBXgDB9O2Cz++0aTdZoh3VAGEjou4R2VKUk0oZoA8teKzpCv4ty4j0hTSNAw+VOob0ZglsCkOBWnetv8czAFt3BFYY532JilqjONug3HgGIlhUUryNnuibDr60i/2FLKbsSdlEqVLmdfpKdLqY6ogYflE54Kklj6mWOVT1qxwAs41KHTZnJ3TCmgIIVgcXe7/zNG4vEJqUkbaTQ4oM+zeZVb5Mryouqi0Q+vmNaO31hbnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1wrXvXQHPVsPdAqpI/hfjgPux6ar1mDRosglCMW6b38=;
 b=khW4Q6wx+PI67vEm1e7zd+dkJSScEfK7Jn+4UTugicYoUYJmOsdIDJgnYANq4nHPf9cnZiyC0fXxykRP5G/xUdYrnrSBpXtrzBGuajWUww502xTrGBUQzym88lyHIB1ztTWZybhbIPFvNTp7yk0y1St0YyEzfFwbnN547yrf0VcTcXaK+OEo5TQeMylkZ7/9AIuK2noo4zgGyqDqmk07aKNZK6b9AtlwSpsl7QKcIXSb6tFSXxS4Z8a4lErp9V0kcoTTEP/pJ3kjvyN3M/IzBjkrw1AM2RaKuIgcsPRKkDvwOeGx9D8isNF3QjaQzcOuQvDwSWhcLumTsFqBbnYepA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 BL3PR12MB6641.namprd12.prod.outlook.com (2603:10b6:208:38d::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 02:38:17 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:38:17 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:38:13 +0900
Message-Id: <DN873H1K2DD5.2889R7DDOGA59@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 11/11] gpu: nova-core: firmware: tlv: add method to
 load the file referenced by a TLV
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-nova-r000-staging-v2-0-afd079026a61@nvidia.com>
 <20261130-nova-r000-staging-v2-11-afd079026a61@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v2-11-afd079026a61@nvidia.com>
X-ClientProxiedBy: TY4P286CA0040.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:2b2::19) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|BL3PR12MB6641:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f7c5a1d-13fd-4de0-75fb-08df4e8afd41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|1800799024|23010399003|366016|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261022115727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: U+KennOryMhFYBoQ9RbcVtaJlu2kMYnW7VPNGSrT1PaHGN05d+tEuCAvm1lW6SFv445QrpCzxcyswGUDnoLW/Q3GcyZbKAmaObiKIxUulEL+9pen9mZa/6dzuIgz/VkoRMn2dNpqF8oY5KkLIY4uUtUy0elPz/ErFBxxZvUH+qYvxTNwMvl0wpJNL8pbrWX3ZypjKdIZHwy94SkuYQdIFREo4YuVJPUSPuGkfomcIe26Bc/0no8ABuRD7E03R6n9DIKvkLl3mSkoHpvLPCEkTQ27h8ikXIxpVL6mr3ez8RXNtM4C6eHfxV0Crcif4DxKJ6++yz2h/3D0WEBvKpHR29Eyc4WmFFGEaQvZ7fbnvbjDKDhlL6RW1WnUxukS2GNtd2Xt+3UISO3roADdw9nDjn1ryKgf3XU0odH/lynpiaeybERH85YJQPhZ7WKfzwD/Wz/FF5Yf0hpznfRkchz45GTq8UFNX6PYNql3Wu7W+23ie0dA/m4eA6T2GEQR43/BBkzraNyBjCEzFoTzRZ+rrDbioHx7SXkM6R2DaY6Cb/rp2mYbrJNc6ZKRDlFIrc8ZmV9/mdi77FFKN4QAW34ycFon9bYRa0XlryHu073BRiG9ODj6BdRxw7MYXobiaawkEcQ0tPntg7X9OXCJ+4gMkiUzvxHYQjlcaCwyNWrYP1w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022115727099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?LzA0R3l5M1RWVWRGKzk2ZzVHdEQzb1g4SEJjeGc1QnRQUkM0TFZvRjd3U2M4?=
 =?utf-8?B?TWhLRWowV1BXb21lR1lrdDFnR29jNTNvNm9ub01GMmhEYUVIdDMrK1ZtUExn?=
 =?utf-8?B?TUNZQ2Q5OG4xcUd6YS9pZTQ1Y25JOTIwL0tJMjdPZ1Mrc3B6Z0phRUJqc0tm?=
 =?utf-8?B?NkFiSktsNGNUSm1HRlF3aitRV0M4UHQ4Wjdjb0VXaURqRjdJcUtWTWNsejhl?=
 =?utf-8?B?bkc0REo1T3hrc0IxYkVNUUZMaDFWd3BvZmtHbWp6L0kveVRaMHpaT1BwOFp0?=
 =?utf-8?B?czZackZCajZBTzliZjF2dEpmV2hvM1NpOHFVMU9ScTVTN3pMYjVHdmxROVlM?=
 =?utf-8?B?bGN0bTVqVURGUGFOdE9kU05rY1NjQllZMDlFTUNVVXZwRDgzV0JPWXhTUFpE?=
 =?utf-8?B?SnlTU29hbDJqcFVqWnlxeXJieUU5d3hBWTlNd2FoNFZwZXlmYWdReGZNYnBk?=
 =?utf-8?B?RzNYQlRUN1NnZlNwekFtMTlHN1JheUh4ZWVsU3JGemM3UWd6NTlDL1VuTmt0?=
 =?utf-8?B?U0pIK0w5KzdVT1phZUFoejRNeHNDVmV5S21OSU1XKzViV3N6alBIdnc4NWQ2?=
 =?utf-8?B?UXlxdFBrYlhpWkhGVUFwbUJaV0NMZjBIRmdDcm0vQjNoNERKQlhsUEVpLzEz?=
 =?utf-8?B?ZDUwOWpQejQxbjRkUlVzbkpNTjRIY1ZGWVo2VVVjSHErbzZ0VmkvdWlaK3J2?=
 =?utf-8?B?eCtLU2Z5azFIRFR4U0NNdjFDeEJyb1JpYlVRcHZJRWp0VzgrNmRwUDNSZ1RS?=
 =?utf-8?B?K2RsSmlXZ25kbkxEWVZBYWErZ0xjRlNsWmIrMS9mSUdxR2pQQUluZmR2WUZU?=
 =?utf-8?B?Yk4xRU1sZWlwZVZOVDdHbWJZUFBNWVZyL0ZGaGJkanZIbzRpOWtLanhDVEZ6?=
 =?utf-8?B?ZFdQT3F4ZzdyWTQrUG9PSWZGUFlhNk52UkpVWnV3N21HUzdSVlVlOVRMeVZC?=
 =?utf-8?B?L3ZTYXVFaVQ5SjVxZVYwSm1RaHI1d3RSVHBaeGIyVkVGY3RXRUNrZnVrTkpr?=
 =?utf-8?B?ckMyQndmT0JCSjlNam5IUnRQRUdCVjE0aEVxTjkzeW1MUUdyVUJueFVYSE9G?=
 =?utf-8?B?VEJjK3pnd2lwTUZPQ2FmTmJYdGJmQ0JmaU0vMjJLUVhNNVZ0c25KcVlEL0tL?=
 =?utf-8?B?cE5WckFMcHdwamFxakpORWhpWkhPM3lKcm9vWlRaWWN0TkFlN1JURE8xM1Iv?=
 =?utf-8?B?bTUyUzdsdHdjNGRJTDZYMmtCcE4wSHhQWHl6MmxxSmNIZ0dmV0Rvckg0am1q?=
 =?utf-8?B?N085MW1SeWVwSnVBdmtRMjd2VVhpMmlvdWllZlpvTVB2bFBaMmFIa0RNbFEw?=
 =?utf-8?B?anM0RXlUWVpCbFl5aWRKY2o5emh6eWs2eFJva1NFeFZwK1ExWFRrL2M3bTZa?=
 =?utf-8?B?c04xbk5GNDBlOEJoekZqb1JVZk9TRkFnQU9wY2xzT05zaHdpZStGb1lSaFJF?=
 =?utf-8?B?R3BKaVdKSDI5cTBEOXlaSnN5Q2xFNlU3RXRWU3ZoYVUzQkhtdU9XOXBia0po?=
 =?utf-8?B?d1F3czQ5bTN4Ny9KcE4raXVLZzNYaWtsd0NjeXkzaHhXNjJXNkh5N1hIdy9H?=
 =?utf-8?B?dHoxaWtrUXRRcUFWa2dWVTY0ZG8xZkFMN21hcXk5L3BXUFlLelFKNkVmaXM2?=
 =?utf-8?B?TitUZlZ6Y0h3Y3Q1S251OXlQdTNHVFhRTTIycUtISnZGSHlLNmFUYjhZaGlI?=
 =?utf-8?B?dHBiTWM5SzdWTTU4aitFVEl5SWRNdC83bUhZWEFpVFU2SytjNXU3SkpkNkkr?=
 =?utf-8?B?b3A5cWwvSUVESzB0WUFXV1gwalNLYStQSmFpbTdpYktUVS9mdkk3N202Ymti?=
 =?utf-8?B?UEJ6Zi9tVE1xeVhXTjJZUkROTHhVNlFXMFBpOTkzcm1hQ2lzK0MyQWsyU21p?=
 =?utf-8?B?WGZyRlFvNHN2UVMvdEpUdFdaUXp5UlJCcFVDcnVvb0pGWElyaDZxRVJsVCtY?=
 =?utf-8?B?VEFrcHdXc3RjaGk4WE9lNmhUMnk2SER3WDdjS2YrT21pcVZTMlhmN3o0WG5a?=
 =?utf-8?B?L0tCeXg3azV4em5MYWRIMzJZaEtzbWsxM1Ewei9FT2FXQUx2Mm5IWDdXRlda?=
 =?utf-8?B?N2N6a2J6K2VBQlErV1lsb3gvV0FGQTFTUlRZYVFIZ0hlU01WRGtyTXFwbEYy?=
 =?utf-8?B?Q0FGc2Jqa2FzMlVNQTBOMldQSGVhQVlpQ2pGTjdZMGJsbmh6bW5uRkZ2OHdW?=
 =?utf-8?B?QUpXSjZpOWJVS3VSN1ZuZXEwbXlGaG40aVZOU3d1Qk9KNXlxN1NPVzFubVF0?=
 =?utf-8?B?ZWppNTYyQTFXMDBFdVl3ZDRMRmxwYjZsQjl4K01QdVU4WVA3anVoUm94eXVh?=
 =?utf-8?B?cFVWczhLWG1yaW1qNm5WRmNTbFA0SGsyOVNLQlB3b25BZktDbnRrQUlxeC9i?=
 =?utf-8?Q?uBkZ+PPSqnxC14J55UzMBU1H8h9hclu3X6+ErEnFT1RuK?=
X-MS-Exchange-AntiSpam-MessageData-1: bgRPN5/k3/BbDg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f7c5a1d-13fd-4de0-75fb-08df4e8afd41
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:38:17.3070 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UIzvdv/be0h//e2Z/hVkqWWDcqwLIg03EEr9RK6l/75yM5loQLKYp+2Ele5sfv+Oh38m+QOhQOzp/FLWvsF/EA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6641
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

On Mon Nov 30, 2026 at 12:11 AM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> The GSP firmware TLV names a separate file in its FILE tag and gives
> that file's length in its SIZE tag. The GSP firmware wrapper reads the
> two tags and loads the file itself, so no other loader can share that
> code.
>
> Move it into the TLV parser as `Tlv::load_file()`, which also fails with
> ENODATA when SIZE is zero.
>
> The r000 ucodes loader will be the second user of this.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

[...]

>  /// Requests the GPU firmware TLV `name` suitable for `chipset`.
>  pub(crate) fn request_tlv(
>      dev: &device::Device,
>      chipset: gpu::Chipset,
>      name: &str,
>  ) -> Result<firmware::Firmware> {
> -    let chip_name =3D chipset.name();
> -
> -    let filename =3D CString::try_from_fmt(fmt!("nvidia/{chip_name}/gsp/=
{name}.tlv"))?;
> +    let filename =3D gsp_firmware_path(chipset, fmt!("{name}.tlv"))?;
> =20
>      dev_dbg!(dev, "loading firmware image {:?}\n", &filename);
> =20
> @@ -198,6 +202,36 @@ fn iter(&self) -> TlvIter<'_, 'a> {
>          self.iter().find(|b| b.tag =3D=3D *tag).ok_or(EINVAL)
>      }
> =20
> +    /// Loads the file that the `FILE` tag names from `chipset`'s GSP fi=
rmware directory.
> +    ///
> +    /// The `SIZE` tag gives the file's length, and the returned buffer =
is that long.
> +    ///
> +    /// # Errors
> +    ///
> +    /// - `EINVAL` if `FILE` or `SIZE` is absent, or `FILE` does not hol=
d a valid string.
> +    /// - `ENODATA` if `SIZE` is zero.
> +    /// - `ENOMEM` if the buffer cannot be allocated.
> +    ///
> +    /// Errors from the firmware request are propagated as-is.
> +    pub(crate) fn load_file(
> +        &self,
> +        dev: &device::Device,
> +        chipset: gpu::Chipset,
> +    ) -> Result<VVec<u8>> {
> +        let file =3D self.get_string(b"FILE")?;
> +        let path =3D gsp_firmware_path(chipset, fmt!("{file}"))?;
> +
> +        let size =3D usize::from_safe_cast(self.get_u32(b"SIZE")?);
> +        if size =3D=3D 0 {
> +            return Err(ENODATA);
> +        }
> +
> +        let mut data =3D VVec::zeroed(size, GFP_KERNEL).map_err(|_| ENOM=
EM)?;

nit: `map_err` is redundant here

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

