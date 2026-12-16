Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B1D606A695
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p0wz62oI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE8AF10E38E;
	Wed, 16 Dec 2026 02:38:19 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012015.outbound.protection.outlook.com [40.107.209.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68D9210E213;
 Wed, 16 Dec 2026 02:38:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NpFvcDX4xWVP40BdCpRnX6e2YQkjQ7+GFGHl+VZopDid642qoyoOGDCh46WP1zrtMaCa2k7tMYTaXANKoHMCRuHkMtxiI0gDSPaofN7fSg3cmT+8G7LPl3nfX3/jq/oheI3gmPBrlafoynt/uHdeA/ctDmOfV93UkpgHQBzrCil6nwfsvPH3thv+UXz1AMNcnuwyOsTlBRkibal+d6B4U/UH9p+svVUZtRP3yOE+mHfN1bPOpSRfCunXekSyR/oQqEheIK+yzvQbRlNKymWXUTyOAYXdnTg+arAZVF8P58Bna90COowgsTYe/wSrDG3mBg3H5qAfrrpnTw3Sqlw2PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KceuJQ6B+lJovEYX2wvSw1Sa54G/nwJ4kEPRzSA7Rk4=;
 b=tBmKMFQ6miit6ZEf2TYzuTbNK9v3mbieTlY4g8isa6OmilgymZspgOUvtreALl7MjRqnr3gJ4EKuGrTzjVrWqZvHswAqNht7TfFgzPSZznQJYtrsxYKwxYHkJMprsVwCyd72oQyACI0aJZJGEjA8QM/cUTKEiZqRW9gfuL0GEOU3xsB5btdKynRNo1gmkJmxM43KzJsdwsQOT4ldJ4x/yqySGEp7Zh3SmnEBGWiPtfTC2xwiFuLiDhwbYeki+3eCgBMWnPcw4WhFyv9d/gAgQcJlGPhShvqKV266CXzo1cHYJS6mCy3SXtsgdoodehW22n4PsbGN4YmolDSPAZlNog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KceuJQ6B+lJovEYX2wvSw1Sa54G/nwJ4kEPRzSA7Rk4=;
 b=p0wz62oIFezQ8mssQ4q30TQfaTMyUBCMMrMHO1Igr5VozK9cKpBF2eTeDZggzF+GrElfbtekSXh33YbGGaQ82KXZSQS06lwweWv9QfGFu6/AD9kOg5QXkp74thJpuLzhsIxW8VMJDNS6eK1zYhl8bak/nmkTJeBfW9eF3+bDGi1+MvqKSDbz5umOcWQuseAyReb4XtfCEKl3vgElCNNT5qpflALeoXiL4UeGGoc/DJIa18fODrL5c1526tr6KI+rg6IV4sooiU140vPN2lMogQ5AKOfQwsWRIsBPnlOw0kbQDyfFKt4FrB2E5DNI9mQ2glDx44Re8lkH9rmZ3dSmxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by MW4PR12MB7191.namprd12.prod.outlook.com (2603:10b6:303:22d::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 02:38:09 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:38:09 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:38:06 +0900
Message-Id: <DNLT43B518M9.2NACX9U9O6702@nvidia.com>
Cc: "Eliot Courtney" <ecourtney@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Benno Lossin"
 <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 1/5] gpu: nova-core: fsp: compute the FRTS offset like
 OpenRM 615
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "John Hubbard" <jhubbard@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-1-17164ae87e31@nvidia.com>
 <DNE44F620LXC.A2OBQ98DK3QM@nvidia.com>
 <e45d8c53-f041-4898-b143-4f1b4097ec18@nvidia.com>
In-Reply-To: <e45d8c53-f041-4898-b143-4f1b4097ec18@nvidia.com>
X-ClientProxiedBy: TYCP286CA0207.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::20) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|MW4PR12MB7191:EE_
X-MS-Office365-Filtering-Correlation-Id: a66ad4e0-0d31-4776-a279-08df5b1d9f14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|6133799003|261009223027099003|3023799007|22082099003|18002099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: fIMK+SGU2lEbMVpD79DwKfJATQvT8boWWPd2gTzT0RZStyhHX45Z/yYTnZuImtISfFxRBdDKGcpNUhcuyPsWAfprT2BfWk9iGIVKcP8X1POZ1UXFNRwtl3FhR4v1iCdJu6p46w4d/P/74su/YBSdGF39+1reHnmKWwvxStXuvp1aCkqYgIV/RsheKKMQ7BqJUlPDaxVDbqNVLw57x71NpkdGu/RNNDob4kUED9P8d9MIlndzGzGHOcyHMaTxj/0VoO9QctLfDC7xkOSR0sxm8IYdz/CQBDplAKPujTIcjaokWCl0XBRWdC+m09lQnaQXvYl61YQfS+lqFFRLl7qZChlSVySqJCVG3g0F0pisdDhGHWyol217Qh9u1gmhWM2ABBw6JEA3gTFdf3OZydwNHk+/lq50ApRD+agYJHY/KoPeOv6psqE02YeGiPVH5NSfjGOqNzKPhzNVKuoRnLn2W+rIuYMXHXj0ldvh74U2D5ixAjvLS69VhiHk+E2aK3063eLldcUOMNYdLlfxYLjsAEGJ5txnORWLeGIsnnD4/YaWi40A8dmHSuCYeriBUoI7Xaq66DyIcq69VCAnZwmDND76rlTVtE7QPnAOkkXUwzJ+AywjBujxsGbnSxNLogRFh7qn2OIlpzwQyI7bqUU/ESVEuxjQXim7rWjt7W8J/4g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THE0WE9MamttRENPOFNrTjdDYXVFdHovWjR6b3FGMUlGNlpXdVFzdGhqc2Rs?=
 =?utf-8?B?V01UU3V2R3pPM3JOT21OWXByVHA5RWhidHp2eVVaeWplMmtDQ1RDQlJaNzV0?=
 =?utf-8?B?ZkZrMGFScW01R0U2b1dzTys2MDhYVC9ieEhaQmpkaUVpOXd3cExnNTBFOURG?=
 =?utf-8?B?eXhKQ29kT1pTMjBzNUN3NFpBRGFHSVcwN1dSNDVUSjBGTFIvMW00YWt5QlhG?=
 =?utf-8?B?Ris1NEdHRGk4SGE5U1BwS29sQitZTWdBeFNSeUZTbXNadlo3ZXVlK2U0MG4z?=
 =?utf-8?B?a2RBcFd1ZnlCTUQvT2svNlVvQ0pRdWZpZVozTFNPaWRQbldPS1hSMkcwOU96?=
 =?utf-8?B?eHdCMk56RDZRbzU1dHRWZElBMXV6clRGMUswcGM4TTBtZzVGSXM1T1FTK2pO?=
 =?utf-8?B?TW1xWVZvZUN1ZEliZ3FnMXpNTzhsSUdTV0V1N3MzMnBKVkM2MGRPSldBRzcr?=
 =?utf-8?B?QWNTR2tJLzVCeUtqcitNSHlOVFRGVFByb0Jtejg4N0w5RW5lOHFub2FZcGV4?=
 =?utf-8?B?OVAxTXNoaXdKT1VkRkNBSEdiWFNlbGJKZjJ1akh2ejFUdGRQejBMN0FnaXNX?=
 =?utf-8?B?ZVoyM2FJM1plK2RpSGJ0ajk1c3RQdktNYlpNblFYTjJyUnhVM0JZcnNLY3pT?=
 =?utf-8?B?bUFBeXdmYVFtS3hhdVBoa3RCZXFIKzdrcHVGbFhhanNYWGk0alZpWjFVV2VB?=
 =?utf-8?B?dlR5UWVoc0FnS3BVSndkN08xR2R3RUhJYUhVT1NnRGpqQnFoVE1wbDZRSERW?=
 =?utf-8?B?c1pTVFJqT0dNclI3bCtEeUsxcm9MeEZpakt3YjVJQTNlM3ZlWklXenMvSmhY?=
 =?utf-8?B?TEZsVjNGTitNSFBZYmxwWG1iai9JaThvbXZ2blV0cTJ2dzVSUkhSTjg0YnY0?=
 =?utf-8?B?OHMzWGxzYzE0TUVjSDhvYit1WEFaMGtkTXY3TEpReHpoQ0JXVnI2RXNlWTZU?=
 =?utf-8?B?eCtKWVhYRThVT1k3N2Zzc3JPbjV5VEYzbzJweTgrNmFTVGlleVdncHFtcXBY?=
 =?utf-8?B?bWUwWFBlMWhoc0RET3h4RG1xWHhQUmV1ZGhRZlN4REFQN0haN0phdktNQmE2?=
 =?utf-8?B?eng4elpoWm96L1E3OTZsZHNYT3Y5cU10WWZ0a3hNVlB0TlhYcnR2RWlYRjFi?=
 =?utf-8?B?ZVpLUFNwQkdHWHlHcW9IalR0T2VsdnJ4WlRGb3hWdVBaNjViR29jUXdWUklv?=
 =?utf-8?B?RzVpRkgrVU1ZeThzMGk3cDdRdjZrdHdxMlJVekpjMHNvY1p0RVdyOFVibERQ?=
 =?utf-8?B?S2o5dHJzbllzK2F2OVNDK3Nyem45UHJxRnRqdmFDYjBZYUJaQ0czZ2Vqcjl6?=
 =?utf-8?B?WXpEVkpSTzFZbFRuQndtNzZpbHQ1ZTlLWGJyRndPL1BhNFU0M2hkbVVJN2lK?=
 =?utf-8?B?djU5VHY1dEF0V2dwdFBkNFdlSU5PUlJmY252YWw5S0x6VmdTdTExWnY1ZFBV?=
 =?utf-8?B?L0FvWnhZV2Fsc25HSm5NOXU4eTNpUC90eU1uMXEzNjRBVE5WaTcxWUhRSFV3?=
 =?utf-8?B?Q3B1TVVzOG00WmYzazRIRCsxbzhVRnk4WU9vVDJyRSszbnpzbjFMbGlhcHJt?=
 =?utf-8?B?aGJqRjZpNzQ2TXdhQWxtZ1djUmZwQWhvL0d2bDdUaDQ1YUF6ZDZZelpWL0w0?=
 =?utf-8?B?Vm9raG9aRldWaHBrdHhJamJOT3NSV3ZUYnNoV1dsbWY5NVQ1N3QrVmVrbC9y?=
 =?utf-8?B?cTZXbGhuMEZLWHJhMzZTRG85TzE1L1VkNUNIS3ZZcnhyYjB0SGYzbTAyWUZz?=
 =?utf-8?B?WXJRSnN2eTZmbGVrbFFUOFVFZy9PRXZGOXBKRU5CeW4zNUJlOW5NK09Ud0lD?=
 =?utf-8?B?ZUJVT0QxQ0o4dUxQeitKK3J6WnVvVlN6MXF5OGlwbDgzeWtHbzlnRHErdnlU?=
 =?utf-8?B?Vmw4c2JESG1MNGo5aGc3ekNtc1NCOWZGamMwc2cxNWt1T2JDT2FyZWxEVzlO?=
 =?utf-8?B?SUFpTHJ1Rm9UOElFcURYYUFRQ2tGVFRpRFVxRXJXTkVJc1lMMlhtcEpUUllD?=
 =?utf-8?B?SzV6TjRwcWpEV2s3T2FyZlFPZ2dGcXBGU3NEMkhnMVpiMUEra2w2cEZiaWVQ?=
 =?utf-8?B?M2R2MTFNTGVVSEZRMW80Y1J6aHhteHg1bUdIdi9kYVovWFg4a015WDFBNUY4?=
 =?utf-8?B?UGFTSTJFNkIzTFBWeTg3VG9heVhVWmEvSnJZK2d5ZGY1MkxFMDQzNWRJcHo4?=
 =?utf-8?B?aDg5Z1F0Qk9qN1oyY0NRUDVENURlZ1Q0cm92SURveTU5QkRxMjlEVzlGR2ZP?=
 =?utf-8?B?QkVjS3FobnRrc3hCQU90VVZwNWY0N0E1eHhUNXNTUTJYSzg3dUJUNDd1eXFi?=
 =?utf-8?B?R1hNMCsvcjVtaWh0cy8xZmdwbnN4b0ZVK1p3MUZVdDJZaGhMbDV2bS9jZnp2?=
 =?utf-8?Q?DLvGpgK7nuDj7CVT/Fyzd/DFyiRsaC1OXpRzdwaYv8EKF?=
X-MS-Exchange-AntiSpam-MessageData-1: dAcWzgXGZHx8Ag==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a66ad4e0-0d31-4776-a279-08df5b1d9f14
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:38:09.3364 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z3/y+2OM38YWWPe2UILWiFt+P3Yu8FBDxK+o/ymKMXd7vKDbBtv8oc8OpLV43un2fyKzTvwzJTWNT/AhQDd5vg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7191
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 11:00 AM JST, John Hubbard wrote:
> On 12/6/26 5:34 PM, Eliot Courtney wrote:
>> On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
> ...
>>> diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.r=
s
>>> index 5976a1730981..23150b5f7648 100644
>>> --- a/drivers/gpu/nova-core/fsp.rs
>>> +++ b/drivers/gpu/nova-core/fsp.rs
>>> @@ -253,19 +253,12 @@ struct FspCotMessage {
>>>   impl FspCotMessage {
>>>       /// Computes the FRTS vidmem offset for the Chain-of-Trust messag=
e. It is measured backwards
>>>       /// from the end of the framebuffer.
>>> -    fn frts_vidmem_offset(hal: &dyn hal::FspHal, fb_info: &FbSizes) ->=
 Result<u64> {
>>> -        let mut offset =3D hal.fb_end_reserved_size();
>>> -
>>> +    fn frts_vidmem_offset(fb_info: &FbSizes) -> Result<u64> {
>>>           // As per OpenRM's `kfspPrepareBootCommands_GH100`.
>>> -        if fb_info.pmu_reserved_size !=3D 0 {
>>> -            offset =3D (offset + u64::from(fb_info.pmu_reserved_size))
>>> -                // This must be aligned to WPR alignment (128 KiB) and=
 be at least 128 KiB in size.
>>> -                // 2 MiB satisfies both.
>>> -                .align_up(Alignment::SZ_2M)
>>> -                .ok_or(EINVAL)?;
>>> -        }
>>> -
>>> -        Ok(offset)
>>> +        (FbSizes::VGA_WORKSPACE_SIZE + u64::from(fb_info.pmu_reserved_=
size))
>>> +            // FRTS must start on a WPR boundary.
>>> +            .align_up(Alignment::SZ_128K)
>>> +            .ok_or(EINVAL)
>>>       }
>>=20
>> Patch itself LGTM and is a definite improvement. But I wonder if these
>> values are still firmware dependent. For example,
>> kfspPrepareBootCommands_GH100 changed several times in openrm releases
>> (alignment changed from 2 MiB to 128 KiB; fb_end_reserved_size ->
>> replaced with vga_workspace_size based computation). Is it safe for
>> fw stability to do this? Another part of this patch removes a TODO to
>> consider storing the relevant values in firmware TLV. WDYT?
>
> Now is definitely the right time to move items that change around like
> that, into .tlv files, yes. Well, either now, or last month, is the
> ideal time I guess. haha :)
>
> Timur, have you already thought about these particular bits of data,
> as .tlv candidates?

Yes, fully agree with this being provided by TLV, actually we should
aggressively use it for all things that look like constants, as they
might very well be less constant than expected. And adding a TLV value
is cheap. I'll make sure to leave TODO items so we address this before
we pull the "stable" lever.

Timur, do you agree?
