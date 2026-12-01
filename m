Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3469F606A69E
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bjnadPYK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9830B10F97E;
	Tue,  1 Dec 2026 14:27:11 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011013.outbound.protection.outlook.com
 [40.93.194.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A362B10E4E5
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:27:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PNPC8vNU3ZXCU5bn/KDEDbEl5Qb3Ufz+JMYwuLvkRASIRbO+KK888vopW0g5xp4K0bmnIhEMOl5gd+9ikaZcEJdJhzS7U+4qCWRXsGr36kjmE4m6Cyouda/iC1Ygw5ZfTSL5gvQ74A3VaCbzemmxjoNE4QKM00+YJ9vnMtYPvVCH9A0fF6IHaLfq6uZK9ShrXdIsbc9iX4TR0wlZqBKjNGsnsRN+tXZMJvwwvYpb0quLGcvMvxjfIc4qlnfFP2BX+I9wV+xcm4RZ5Wx+XBzg2nFnjTp0Z22UDYgak2q9+fGV7cnodO50Rfl1w95NdjiT0YCOAWEHEzgzT0kZe58Mog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NO0FmppNycGcdzXkrDND2bt8QpS0efNp6biRnaRJSHo=;
 b=frDTpCMtiuwwQmSWZsNbCXOcK+bRLgQg2RmcR++7Roh3O6J+DgK8yw9JZS8utnViYolbj+KbuFbe/kYdHHQCsqPWmEGHWWoBMkSTAu1XCvMiLilb86GVwyMQX2LNYprj1kZjUcbiRODKeUj9BwlmCYaCJ5mXLC+9Ak6Q2RmJmeLLfnS8emoBSpMft/OAeNLcknSvXXjjmYLN3t5hcpQVS6T/tKsy6QbXLGRpjdivavXGTRjOiGtzus1CsX3LJEmumV7dbGI1xGPgCpvRnMDa/rjgbZh78BAdnItBmbLDi0vVkMScjJNkD3z3ZgawSr71rLvxLEJynkARnxwVkl1beQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NO0FmppNycGcdzXkrDND2bt8QpS0efNp6biRnaRJSHo=;
 b=bjnadPYKeq8WgGMqkSo+CQjMvjLxabpDZsEDgy3Mltf7OIxhWfOFs8remclOj4BVfmnck0EcgWsFZILSzIFMtUWyKZZqQLvxpvNpvxVuY63RbQUmq0G4R1RZZAOCcbpdz2g5tjVLKw8FuUS0j8uqPFbLBxBXN+CX+2ooeYJaVtbfwQkecVypJ3miHcrAeEiLxxlQZFkBVjetKNfiW5Yj1E32Tk0yfAPAr39wGFxoK83kPcKMvM2I9ro0uI3fMHQ4IhoQEWH1L/CQzHNix00nd9BDVKmjziMOMQxlZ6QitJ593HnD+wnoq8LndR8B+l+k7Ew1zLDxC4YjPKac/caPVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by PH7PR12MB7454.namprd12.prod.outlook.com (2603:10b6:510:20d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 14:26:53 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 14:26:53 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 23:26:50 +0900
Message-Id: <DN9GSKM18HPE.36D9QF5TUJHN2@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 11/14] gpu: nova-core: falcon: select the BAR2 engine ID
 for framebuffer DMA
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-11-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-11-cb94f87b5674@nvidia.com>
X-ClientProxiedBy: TY4PR01CA0101.jpnprd01.prod.outlook.com
 (2603:1096:405:378::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|PH7PR12MB7454:EE_
X-MS-Office365-Filtering-Correlation-Id: 09e09952-672b-457d-876e-08df4fb72559
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|10070799003|23010399003|366016|4143699003|22082099003|18002099003|261021123027099003|10067099003|11063799006|56012099006|261102123227099003|261026121527099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: RTqb3RlFQvVQ+y2dZ0a8mMNVo1ApGJVODa6TUvHJ5KUdBasn72k3R9TvmDwMzNBU7HyWasXZB5MX7rkJqTYBIrQsoDQB3H91LGoimJpd2MnsIuCZI+Ucf42CjZvqXPF4KpZHidLsJPTtWj2Uj5LvlRSSIzA5fnPl8SosF7ChOwcFlee60meG6NgI7DytY87UarCxI+GzklX2y4bwf1uT8er3CNpqVvRFY7sMcGyzWlMSdiTSr5RMKVtzkr+Rkw+m6CKf3TZGj0LW7XGltGGCvn4myaMBV354fLCIoesr0bg/KvwezJae8fqrGYlsbbf4/xEvoElOqQCfCzqijgAgy7BWKOW+VCfMJvdkzfZ3KYpQwvLSDae6MCFlR6PD1trtWnwJARZ7wfMp/4OCEykqkzGX7przCKNteieLfXKMHr0Eq1iG3475ET9Rxcw54ur4Fidl64fJEo0yIf02O8ZyUfSdUjSoEUwJGBz/Z7W3tNg8lhdaQFhVK4xCnwW0GTYUgPePVnQ0kBAeidGti1GQlp28NRxUPBA15Ei0JkeqoUcADqm207rcYs5glbNN5LC7oufow2nghW3gr0mgC2yY94BViQjpy+W8NPwIEjYbhhjPiHL7Qkmxa/C/SNYIpTDjaWSoVcpBsTc1AnOgclOq0qtJgJteJTICE7SDORJp1wA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(10070799003)(23010399003)(366016)(4143699003)(22082099003)(18002099003)(261021123027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261026121527099003)(261009223027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c1BZUWF0TE5zTDZsSGZQWkdYekY3RldpT1hnSGxjRUVQZmlHeFNyS3hSYktu?=
 =?utf-8?B?ZFVGTjdUS1d3TStTUzFIS3NXNERDZnIvaG5wOWNRQ3BSUTZiV09MRE1NQzRq?=
 =?utf-8?B?eEFQekl1c05oZUhickZ5NW5BUXo3Zm9GRDAxQmQwd05kUktoVUYyVzE4QUdV?=
 =?utf-8?B?alc0RDlBOUJnZ0MrdGZPN1VJYnVIMnJqaFR0aDhqK2kraDRWS3RRWWhma1hY?=
 =?utf-8?B?bE1jb0RxbVNKQnNmQWVnL3hiZkJjaGxlZ2RDQ09LOVdLdjVsMERPbTd0cS9x?=
 =?utf-8?B?UXE5U29DaWc3MGlmaGpHKzZhenIrR2hmQU4yL3BjTnAyQkJZaWNTOFhVRFlM?=
 =?utf-8?B?WXZaQ09TU2ZOLzhrdHIxdjNLKzh4UjhXeStQcEx3MFpBUGEyVUFNbDQ2cGtV?=
 =?utf-8?B?VU92cEk0RCtTWU9uZGtXY2dPUm1EQytZRlVPZFZ4QllodjBXbVVHY0pQcG13?=
 =?utf-8?B?ZVUxWVBnK3ljSW5tOVRPWFphb3FkQnhmQkhuOUlXNlQydnRYVmg5NU1xbGZB?=
 =?utf-8?B?akViWUtTeWhlMnduTDhzM0FCWHRMWnBRQ21tUm5URTBQbWpBZEozVE00OE53?=
 =?utf-8?B?aDhYZDRlTjBFeU5ldytGRmY4NXhTSlRNMHpONzg3UmpvUWxLeFdKSzNDSDZW?=
 =?utf-8?B?S2tDazdBZWlyM09LdVhuTndMV2dZbk13T1N5bGEybWFuYnNCODRsdFZ6Y2lE?=
 =?utf-8?B?RDIxUTdwUWdjd1RaeTNhQjlQaStJRnQxaVJteDloZ0FXMzhSdXRDc3VCNE5B?=
 =?utf-8?B?bWF2MmFqKzBNd25kOEhUTTdBdjQ1NTNHK2RmK3U3cWFyek5YMWFLYmZtM24y?=
 =?utf-8?B?YnB1YURybExjMUVaNTI1VUNyWlRGVDBQY0JaSXBZdzlvaFhiUlk4Ty9QZlhB?=
 =?utf-8?B?STlIMm1UdjNtamNuTCtQcXFWRWRwZGVhSlFoSjl4ek5sd3hyaFNsWGhSdits?=
 =?utf-8?B?cjhvbVpYZCt0Y2tQKzliUXhqQUR3dnNGQ2ZDR25QSWdpcThvTmVCa0VxM2xl?=
 =?utf-8?B?UTRoZk9TREZ1UWQ3UHVVME4xV3puTUF3SnpUTkw4K0dyVk11b1A2OUtNOUli?=
 =?utf-8?B?VEJRM2x5dFE2eXRKc3R6RU5remc5dEcySGdScHhPMnRCenhXeHdwNU1vTWZ1?=
 =?utf-8?B?M3N5NWJ0NlJTaE5MUWE2Qy9weGkweHEwRFJYSE5xbkVIeENUem9qN2lvMnA2?=
 =?utf-8?B?ZzBLUEhHZ0RxUnhUS21HUjl3cGNtLysxMXREZnU5MFVrM0xva01jNXV2UkJM?=
 =?utf-8?B?Z2ZiRnppekZWRTl0VklxREVLWlkyN2dOZGQwWnZCdUlQRkJwWDB5SmZ2bUVC?=
 =?utf-8?B?OWQ2T3FuZHYyT2hBbnlOcDJzUitJNHZXU2FJVTJPZ05BZmtTODBHS0FyaDJy?=
 =?utf-8?B?dm85NHJGMlFjWEVYQy8yM1pMR3paKzJvN3JPVWhIZXBqenBwZUVzbGtzbEJB?=
 =?utf-8?B?dy9HWDJqYTdodVVNZElTSmFqSWdQMnBUaDlrNUVDTHg3UGFBY1R4eTdialJJ?=
 =?utf-8?B?aWlDdlorbFZjdG13eG1RNG8rSW5xVkZlS01HV3EwaDlzSmJMbWwzdlM4ZDRu?=
 =?utf-8?B?VklqWHY5RDVHWkc2MWVBdkV0WWR1Lzd2SS9SUGZaYjVLTVZNcUQrSkNmTUYz?=
 =?utf-8?B?NjlaQm1QNmhjM0Z5Q09mbExTVHU2dXhXK0NVeUkybEFmc3ZhYmY0ZThNbEdr?=
 =?utf-8?B?allFRHlEUkE2Vkxsd3VoVWxHZzFkZkFvNHZ6T1ZQSFZBbEVObTc4MDZiUDNz?=
 =?utf-8?B?bnZlSDk3TVNzaFIzSU1kTUFmQzNET0ZESE1BUC9XQnQzd3NpZ1Y0OGh4OUxV?=
 =?utf-8?B?SUVaZmRhSWthQTZuYXEwODAyakIxZU0ycStoTEpiM2ZMWGlwajAxYVlxcVJp?=
 =?utf-8?B?eHBmSlRDUUt4amp4dE5MR2N2ZjIzcVZGUjVQUGpUam03YXgzRERuUXV6N1k5?=
 =?utf-8?B?SUhwN3d6aHdtUWxvR2lMc1BFU3dBSzBOWEEzY0p5MmFuMzM3Z0JOcm9jSDFX?=
 =?utf-8?B?ZWU0aCtTM3VOUjI5Mm9GbnFUM2JDS3dUbkFUQ0lrak5PV0IwSHhmejRwb1Ny?=
 =?utf-8?B?YTZ1NjRKZEJicm9rcGxQcGh5WDdUNDZSTTg2ZTVSUHNQTnpzb01ISU9uWWcr?=
 =?utf-8?B?TlJRZFdsS0JmZmNMQkxMTXFsRklYSm9FcGk0N2YzeEVmSm1Fc0FGc1Y3STdv?=
 =?utf-8?B?N2VDSmZzdFAraCt5VkkzYUhnbVdaZlJyeWRlVE5nOGkrRDAvendjcEdKQmRD?=
 =?utf-8?B?KzNCelROZWVXZ0NLWUFCK3B6ejZiN2U4Z2J0QVYwSTdZeEc4QlQyTlcrRFhO?=
 =?utf-8?B?V1U3MDZjUFVsemZXOWg5bmtFOGQ0VzYzeXBHYm5uUUZXemM3RWprc2Vqc2xy?=
 =?utf-8?Q?CQK25ucHsqBS84yIpt5BjZLqJ+DvKb/Io3aPrFybsJyTO?=
X-MS-Exchange-AntiSpam-MessageData-1: wqMNn04kW4RyJA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09e09952-672b-457d-876e-08df4fb72559
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:26:53.5398 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OzASXcbWv6fIujC5NQ2THJh3PnKOOGikwbSobY7/BLUw0//RtstYUDu+krFHvgfBA7qc4b9BUuO4iQvPpVmkKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7454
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

On Mon Nov 30, 2026 at 6:28 PM JST, Eliot Courtney wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> When Open RM loads a binary from the framebuffer into a falcon by DMA,
> it selects BAR2 as the MMU engine ID of the transfer, in the falcon's
> FBIF_TRANSCFG register. Nova-core's definition of the register has no
> field for the engine ID, so the DMA transfer code has no way to select
> one.
>
> Add the field, and select the BAR2 engine ID for a DMA transfer whose
> source is the framebuffer.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> [ecourtney: match on `FalconSegmentSource`, which replaced `FalconDmaSour=
ce`]
> [ecourtney: set TRANSCFG target and engine ID together in one `match`]
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
> ---
>  drivers/gpu/nova-core/falcon.rs | 37 ++++++++++++++++++++++++++---------=
--
>  drivers/gpu/nova-core/regs.rs   |  2 ++
>  2 files changed, 28 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falc=
on.rs
> index 0a375394f71a..fe6a84509d09 100644
> --- a/drivers/gpu/nova-core/falcon.rs
> +++ b/drivers/gpu/nova-core/falcon.rs
> @@ -160,6 +160,19 @@ pub(crate) enum FalconFbifMemType with From<Bounded<=
u32, 1>> {
>      }
>  }
> =20
> +bounded_enum! {
> +    /// MMU engine ID under which the falcon's FBIF issues a DMA transfe=
r.
> +    ///
> +    /// A kernel driver should select `Bar2Fn0`. (Only GPU firmware sele=
cts `Own`.)

This says that the kernel driver should always select `Bar2Fn0`...

> +    #[derive(Debug, Copy, Clone)]
> +    pub(crate) enum FalconFbifEngineIdFlag with From<Bounded<u32, 1>> {
> +        /// The engine ID of PCI function 0's BAR2.
> +        Bar2Fn0 =3D 0,
> +        /// The falcon's own engine ID.
> +        Own =3D 1,
> +    }
> +}
> +
>  const PFALCON_REGION_SIZE: usize =3D SZ_4K;
>  const PFALCON2_REGION_SIZE: usize =3D SZ_4K;
> =20
> @@ -434,19 +447,13 @@ fn dma_wr(
>          // Declare `dma_obj` here so it lives long enough for transfers =
to
>          // complete.
>          let dma_obj;
> -        let (dma_base, fbif_target, len) =3D match src {
> +        let (dma_base, len) =3D match src {
>              FalconSegmentSource::Sysmem(data) =3D> {
>                  dma_obj =3D self.dma_stage(data, src_offset)?;
> =20
> -                (
> -                    dma_obj.dma_address(),
> -                    FalconFbifTarget::CoherentSysmem,
> -                    u32::try_from(data.len())?,
> -                )
> -            }
> -            FalconSegmentSource::Framebuffer { base, len } =3D> {
> -                (base, FalconFbifTarget::LocalFb, len)
> +                (dma_obj.dma_address(), u32::try_from(data.len())?)
>              }
> +            FalconSegmentSource::Framebuffer { base, len } =3D> (base, l=
en),
>          };
> =20
>          // DMA transfers can only be done in units of 256 bytes. Compute=
 how many such transfers we
> @@ -480,8 +487,16 @@ fn dma_wr(
> =20
>          self.pfalcon
>              .update(regs::NV_PFALCON_FBIF_TRANSCFG::at(0), |v| {
> -                v.with_target(fbif_target)
> -                    .with_mem_type(FalconFbifMemType::Physical)
> +                let v =3D v.with_mem_type(FalconFbifMemType::Physical);
> +
> +                match src {
> +                    FalconSegmentSource::Sysmem(_) =3D> {
> +                        v.with_target(FalconFbifTarget::CoherentSysmem)
> +                    }
> +                    FalconSegmentSource::Framebuffer { .. } =3D> v
> +                        .with_target(FalconFbifTarget::LocalFb)
> +                        .with_engine_id_flag(FalconFbifEngineIdFlag::Bar=
2Fn0),

... and yet it only selects it for a framebuffer segment source.
Shouldn't this be unconditional? Or what justifies this difference?
