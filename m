Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EA7606A32E
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cadxVRTc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53CC510FB1E;
	Wed,  2 Dec 2026 06:40:41 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012012.outbound.protection.outlook.com
 [40.107.200.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21DE810FB1E;
 Wed,  2 Dec 2026 06:40:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fEoaRgujY0OB4RATvQGL2L6XY9wgYP+o8NnYffw0CNEhDIt7yBeuEmqp+Cym1TGmzDqPYR1lmVG6vF7qup3hJYdIxgnurxkgbcQ2RzM1J4DiirLg8PmIyzJpb4huLEpzXmmedXCJed0Ogkwqld9+NaS5l1NzkXijuv0+33GXIEWTmNjYLxlePisCgXr9s5lcWmPJrgQ+LvW7WNxKarAMiJL7BN9PSL9y2MnNVZCjzb55g2Lx+81jn5a0vOPsRYPKnpAJM9unTwVv/B1MnO9RdYxgsvKBuq+wkdoSpYa/FblI/T5vhE3ewTSA9D3x4Qg8WulLQqJDTSKdLN2nn1FoOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C+kkZYJv/Tq39VtXRSiXuq0/nkkdFmGtTs46gy353hk=;
 b=F/y2KqiVgWQAg0ZdTv9dkgsg2F1EDEE0R1l0k+s7VEQZSA6w+DhxQm7up8zXkZuEr95V9r7JW7dJrJ9wXy6dSGe3caO9cTColo8mMETsMXvSYweEDsqOLKSjQ8tr06x1CH30lCyf91y1NwEyO9Up1BKTqdUcktZYvbS1xfXzFqRbU4B/fQfDQ2uvx8J2ql9pq5j8i21UbcBJ5yjSaxa5d07hUpTZVG7z4MCJI1P3ZOXC3/a/GIdLPfUjTN6HuI08OfiEt2ubo5kQ5wTmGfIGL6EDElPpBC3dFH0U0Otv8uZO934yHHnoiCF0w+KNmL6lXx38lKZZZbAf64252i52vQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C+kkZYJv/Tq39VtXRSiXuq0/nkkdFmGtTs46gy353hk=;
 b=cadxVRTcSykprj6kMES677QIooYWCmEJn+wtHFhs3rxIJ0DZp8Or8p+uJr10j9T2TfqCHPHN/dnI2Gsqxex/61fFbvQGOsnbv8eMyGXaU7nZyFOlzo+hkhACGr4xDrAG1jmqGSf2m9O5/gx8BDi4D+MoUqSkMbpg4GJDmi0ct5Xss1QjOtETsDLhDWLI71GsfXPkmslZumOTahHMCJ+3NO+g4goAgDlbAGAteE/g/Vl4GeHWy6+FZ9piS4SsBa6CI9l169AbEXQYH1xy/XKJyAcPZX2BfTEfDCPtYKJaRp7FhZnYquPFfGlFIcfqXyfWEMvjhysFNj1iuM2QL3jZWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 CH3PR12MB8548.namprd12.prod.outlook.com (2603:10b6:610:165::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 06:40:29 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:40:29 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 15:40:25 +0900
Message-Id: <DNA1I02AUXVG.K5N004AKVIPB@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 11/14] gpu: nova-core: falcon: select the BAR2 engine ID
 for framebuffer DMA
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-11-cb94f87b5674@nvidia.com>
 <DN9GSKM18HPE.36D9QF5TUJHN2@nvidia.com>
In-Reply-To: <DN9GSKM18HPE.36D9QF5TUJHN2@nvidia.com>
X-ClientProxiedBy: TYCP286CA0284.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c9::15) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|CH3PR12MB8548:EE_
X-MS-Office365-Filtering-Correlation-Id: de9ea416-d9b3-43cc-101b-08df503f279c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|10070799003|1800799024|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: gg66aSw/vVSdP4z8oUcBOIVqbxgDzXpnHu+oyRgwJMI7mjMeHWOdNe7Pv3M04U/Ap5OvyLU3kujsjr+UOUiiMSjeb7Aejdd7fOerMP84Btc7rd6V17ZCGjAyMDRDipVXdVJ87Ze1JLzv2wzP9jnf4kud74mViIUF/ARor+vcdP/F4Uy7514PGs7oKxeO71vZid/POQSW3fIEtiWzo9BBcM27dRAc+b5cSl/HBr5pFh9JZiPtkAEO2q2wUfurDQP5w+GZyvmYNVZmOImegOfuw6mKw5HkObzZ2o7cgkjHz5bbAB6GzFP0DvKra93aU+nQZyrdkzoSYNiKhq1YBDq23A6TX2l69a1qG6FIDKJUP0180egQL0Eck7PwXYn6kEK8DPND36AWfdtSkZsNt9Q/xyQfax6agabXgQyeu7oS72Ua+pkebTOdKIhEQuzrmhJAAeuHyA/qRd+7Ar5hclEF00AhRgz0YGBhWn34leJ6UsohJmHtxU0hAXk0VQHeyQfx5VDFBI7CpPjya1M6mEzU+aX3R13v0yoiYz6MuXOoZqUb4tDuKe8kQC3QHJqPr39aQZHkbOUkaPXV8jqnhJDAWkfCBJwjTsUhblwJz8j16uthZ/pTzZMJMpgoaPjzIQIS91ODVlc+h1ILr8lcMSV7qbfGXFaINkwmyrF9HFRCrcw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(10070799003)(1800799024)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RmQ1ZnNVMFBPeEhUa2pZSFJlS2xWK093TnB2RHpKTzJiOUE5b1JqN1FuNUFp?=
 =?utf-8?B?UVdCaUo0aTFyRXVadzYvNXBMdzBWeUw1a1NkWG80MWgxcE12MnJDelJDNzJ4?=
 =?utf-8?B?eHFkVncrc2hOejE0TndQZkM5MDdQNWZ6djFCd1kzOHJXTkxNMkRTaS80U25i?=
 =?utf-8?B?QXVYVzhMSDR1QUxQWnV1blRBcFMzZGtPRlM3aVhBbktFTXZqS05wL05jeEd0?=
 =?utf-8?B?anlGN01teTQ3cW5jZEt5Y203RmdqbkFUR0lBdnNYenJtcllvckg2SU1vMm9D?=
 =?utf-8?B?bmxseWZmT2lsVXJURzVrWGtwcGNQMWxQR1dId00zVUFBYWt3bTM0ekhhcHAw?=
 =?utf-8?B?dlJ4MXQxZGFNejlBZTh3MGFIYk8rTFN2SE5vc0wvNXp0S2Y3bTM5TnN3eHBv?=
 =?utf-8?B?OWlhaGoyOGROVDdLbHphejFNSUFoSU05NHBNZ2VQaDNCRDM1VzVjSEJJRkxD?=
 =?utf-8?B?VmhqbnYvMmI5b25nVWk2RHJjK2o3WGFIemliYlRpUTB6aEs3aC8wUXlqZG4r?=
 =?utf-8?B?S2RrOGUzdGdxdEdYM3Z2blZxVk5PSXRveDZpeDhYdDBEdXU1ZVhQbXg1aDRY?=
 =?utf-8?B?M2FNSXRWVFgxT3VUY1VWUUYvbUlnR3lVTGpsNTV2Z0NxOG5UdExoRmgwOXNP?=
 =?utf-8?B?L25zTU0zRnBqNVB5OVJiRjlNMENRNjRHdm9uYXRsVlFYWDBQMWlIbG1wV0xL?=
 =?utf-8?B?OXVsSkI2dTh1L0Z5ZXBSNmZBMXlUK0lkQlNrcE5MUk05Ym12MmhtbGxLTDVo?=
 =?utf-8?B?M01MNU9wWEZlaEwyRmt6M0Vua2pTNkI3Ukg2ek9ub2VOSVQxOEJzUXVlcTQv?=
 =?utf-8?B?RUJCek83TmlmMHN6eCtVVlVrazUwZURlNTh5WlBranFXVTh2L09ydzRCYSs1?=
 =?utf-8?B?dTNIeW9XbUduN1VxNVdBT1VnMG9wMngyQXVUcUFDMHl5Z1NxR1lLSDdNVDFh?=
 =?utf-8?B?VUludmZKZGF3cjVzc25RcWV4Y0hZYW9vY2huRE54M2YxcThIYWNJcHl0eUFw?=
 =?utf-8?B?WVBGNnNLVWVhTVlENXNyL21vTW45dEVSVzhuaVdjai9IcUFmRGd4dE0zTCtL?=
 =?utf-8?B?MHIwUVRvT2tGU0xGZDV2K0FnUmdQZUY2dTRramhtK3FNbWwxazJpMkhHaGk1?=
 =?utf-8?B?aE9FbW1wckRyQmE5QlJmdjlkNzd4eEJiNHI5SlJkL0JxTXRhcTVLWmhTN3pC?=
 =?utf-8?B?TGUxTnRaNHYxdE4vWTBxdlY4akhybHJ0SU5UZ2hwYVh5WnFQTTJJRHk3aWlW?=
 =?utf-8?B?L2x4RVZJMmVyOTMvSHhNY3BKQVVTbHNiUmtGNFBtaUhMWHVFR0tNQUlvZ3Ar?=
 =?utf-8?B?TDJLOWtqTHBEQWxZYlFwZzFWeDZUdnZncVZiR2ZrQmJqUWN5by92MElzZmxC?=
 =?utf-8?B?M1ZDVTVIajBrR2hROG5qUkVZTmlaT1pkeU1aWGM0QjNMSGYyMVgyUElIa0Fk?=
 =?utf-8?B?L3ZTOFg1WlB0WU1DRVR6L0Y4UnJhYm16TW51SmREVXVDcFJiUFFyV3FQWU5U?=
 =?utf-8?B?cU5tdGFpWE9VTzNoZTc0YmVEU21KOXhjUDRqN3RDVWJvcnJncjBsUmtXNGtm?=
 =?utf-8?B?MVdIRFJRcjdOZEhQNzhVVG9sd09hR0pRd0s5N2R5MDdaQ1hHMUNRTlkrT3pt?=
 =?utf-8?B?L09jUk9qdWlBdEdUSTl4VnE4dUxnQ0ZpUVpyNWZOb3VWVGs1WWc4aVBLWWFh?=
 =?utf-8?B?V1VoL0EzUEUvU3U2K2RDT3lWYnNJSmhXcjRtRlhuWHlnOC93Y1IzUG9MaUY4?=
 =?utf-8?B?UGxYSVY5OTZaalo3VU5rSCtzM1I2aTZGd2xyTnBmaVU1eHJyc2hueEdacFpv?=
 =?utf-8?B?cjVRa3hTQU5xWGorODdmUnpLMWRsN2dmTG1VZEFlaG1zb0xKMHFaeUZOS3di?=
 =?utf-8?B?NWtQZUVMbkpUSi94c2F3UjEwdWwrbnZGV3hTUzNHUlZOVFYzYnh2cUd2UTA2?=
 =?utf-8?B?QWROUnNmM3pXaDFUWnMxRDQ0UG1yN0M0ODZTMkpnS2dKc0N2NXRCSk9YWEZo?=
 =?utf-8?B?ZmVSZlQ3UXhtWEFPYVFMeTFLTWM1Z1puTEN6Q1o0OSs1VVQ4UDdaUWczRGRO?=
 =?utf-8?B?ZmsxTFBFWnFpbDU3YSsyY2hFSkQ2UG9GZ1NaYW9ObzJiYi9sTTVyeDFNTlBy?=
 =?utf-8?B?TFRxampxbWl3NTJxVWdsRGFOdFBsOHNuSzdXRXBsb3lwL3N6blE3dEI4YkNs?=
 =?utf-8?B?dmpzZytGRkNOSXB2cnRJcGhCV0thTnhLdkp0UGNCMGhDdUlZWEVJQXhQVXZq?=
 =?utf-8?B?cGhoc29tYVpLUks0ZmF2d2hSQzRWUGxJTnJjV0JKZ3FkeXphVWRHNDB2Z3lF?=
 =?utf-8?B?Z2Y4NXdMaVlSVEFCdzN2MHg4N3Rod2E0MGtqd1cvRVNSTnZ3cGRqSWUvc095?=
 =?utf-8?Q?ZcFzB/ORMv77X0Z+0g5DZMnb20nZ0limkGEEbl8aBJlT2?=
X-MS-Exchange-AntiSpam-MessageData-1: bfbszzaNRO5pQg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de9ea416-d9b3-43cc-101b-08df503f279c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:40:28.9914 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tGLIkweDV4naLjUwVdBG9ehGlE/rFpEmBTpPbqq3qC3rKGkq7jMxFJvQjFO6Yd84QucY+Ls6PYR8hAObgr6yZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8548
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

On Tue Dec 1, 2026 at 11:26 PM JST, Alexandre Courbot wrote:
> On Mon Nov 30, 2026 at 6:28 PM JST, Eliot Courtney wrote:
>> From: John Hubbard <jhubbard@nvidia.com>
>>
>> When Open RM loads a binary from the framebuffer into a falcon by DMA,
>> it selects BAR2 as the MMU engine ID of the transfer, in the falcon's
>> FBIF_TRANSCFG register. Nova-core's definition of the register has no
>> field for the engine ID, so the DMA transfer code has no way to select
>> one.
>>
>> Add the field, and select the BAR2 engine ID for a DMA transfer whose
>> source is the framebuffer.
>>
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> [ecourtney: match on `FalconSegmentSource`, which replaced `FalconDmaSou=
rce`]
>> [ecourtney: set TRANSCFG target and engine ID together in one `match`]
>> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
>> ---
>>  drivers/gpu/nova-core/falcon.rs | 37 ++++++++++++++++++++++++++--------=
---
>>  drivers/gpu/nova-core/regs.rs   |  2 ++
>>  2 files changed, 28 insertions(+), 11 deletions(-)
>>
>> diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/fal=
con.rs
>> index 0a375394f71a..fe6a84509d09 100644
>> --- a/drivers/gpu/nova-core/falcon.rs
>> +++ b/drivers/gpu/nova-core/falcon.rs
>> @@ -160,6 +160,19 @@ pub(crate) enum FalconFbifMemType with From<Bounded=
<u32, 1>> {
>>      }
>>  }
>> =20
>> +bounded_enum! {
>> +    /// MMU engine ID under which the falcon's FBIF issues a DMA transf=
er.
>> +    ///
>> +    /// A kernel driver should select `Bar2Fn0`. (Only GPU firmware sel=
ects `Own`.)
>
> This says that the kernel driver should always select `Bar2Fn0`...
>
>> +    #[derive(Debug, Copy, Clone)]
>> +    pub(crate) enum FalconFbifEngineIdFlag with From<Bounded<u32, 1>> {
>> +        /// The engine ID of PCI function 0's BAR2.
>> +        Bar2Fn0 =3D 0,
>> +        /// The falcon's own engine ID.
>> +        Own =3D 1,
>> +    }
>> +}
>> +
>>  const PFALCON_REGION_SIZE: usize =3D SZ_4K;
>>  const PFALCON2_REGION_SIZE: usize =3D SZ_4K;
>> =20
>> @@ -434,19 +447,13 @@ fn dma_wr(
>>          // Declare `dma_obj` here so it lives long enough for transfers=
 to
>>          // complete.
>>          let dma_obj;
>> -        let (dma_base, fbif_target, len) =3D match src {
>> +        let (dma_base, len) =3D match src {
>>              FalconSegmentSource::Sysmem(data) =3D> {
>>                  dma_obj =3D self.dma_stage(data, src_offset)?;
>> =20
>> -                (
>> -                    dma_obj.dma_address(),
>> -                    FalconFbifTarget::CoherentSysmem,
>> -                    u32::try_from(data.len())?,
>> -                )
>> -            }
>> -            FalconSegmentSource::Framebuffer { base, len } =3D> {
>> -                (base, FalconFbifTarget::LocalFb, len)
>> +                (dma_obj.dma_address(), u32::try_from(data.len())?)
>>              }
>> +            FalconSegmentSource::Framebuffer { base, len } =3D> (base, =
len),
>>          };
>> =20
>>          // DMA transfers can only be done in units of 256 bytes. Comput=
e how many such transfers we
>> @@ -480,8 +487,16 @@ fn dma_wr(
>> =20
>>          self.pfalcon
>>              .update(regs::NV_PFALCON_FBIF_TRANSCFG::at(0), |v| {
>> -                v.with_target(fbif_target)
>> -                    .with_mem_type(FalconFbifMemType::Physical)
>> +                let v =3D v.with_mem_type(FalconFbifMemType::Physical);
>> +
>> +                match src {
>> +                    FalconSegmentSource::Sysmem(_) =3D> {
>> +                        v.with_target(FalconFbifTarget::CoherentSysmem)
>> +                    }
>> +                    FalconSegmentSource::Framebuffer { .. } =3D> v
>> +                        .with_target(FalconFbifTarget::LocalFb)
>> +                        .with_engine_id_flag(FalconFbifEngineIdFlag::Ba=
r2Fn0),
>
> ... and yet it only selects it for a framebuffer segment source.
> Shouldn't this be unconditional? Or what justifies this difference?

I think you are right and we can set this unconditionally.
