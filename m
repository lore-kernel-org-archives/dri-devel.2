Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D457606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j7TaM1fd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F8E910ECFA;
	Thu, 10 Dec 2026 00:05:24 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012037.outbound.protection.outlook.com [52.101.48.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5801710ED01
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:05:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QpqkN36FuEkvDhzNslDyeZudgUXhdv7LnsKuakcdnaVfu7tEvN1sfGJvHqdGT8Ff4lD4F3tEJvzX00hjKH35UOa6CXOcr1HSQu232Ct7TJlfHhkFclyMHFgbV/5flFAV1crnyM2fsyAC0JQW8r0JuBkwgO9M/5m992HnEl4coaTpK9D5zBdjkuwTOOKdyX7VmspylMIBDy9GECpaFtNJswdEgBBQzyVD7B19iSaqo7JG3i/Yd1KbnEAFQ7xtFVcZdi5FsnzpUySXM/u8tVDNE7PoszFbltm8tCTcXoz9/vEw5PSoja5eM2SykA1fkKrPdHfju3Hh34zXyAIQn+bB+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x05aiplL79vXOHx7/dsAA1B7KgkDQAGoOjvQYwiABSU=;
 b=xCKFabZpAnXBHiLNgBFWXTKfW+ZTXohHfY4iMqkRnq/Des+KcjPKw4qSt1OJHHNnlzUf2KTaCFOpOuAH65/G79de5a2qEGlQLPoQAcvMSl5PI53heBXWwMbx1iJRODijhvyAWCgKkhNio5xF339Du2gMPjsFRr0MlpUuX9ETlryGTL9+G4/MQGelgqx6lc4RVdW4cKzbkNADaCgzT7KQgvcDDv5i2eiRVXgs5VrfSt9qryz0QUv1qbjIIqsjPlps7uKaoXGfS2zZlzFnVP5m4eko1h0z+skwqwJlwQQm0cib11IjR/Z5VbvQu9OrrvAOahrXahxPsquHgwOBNIkw1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x05aiplL79vXOHx7/dsAA1B7KgkDQAGoOjvQYwiABSU=;
 b=j7TaM1fdH4wiKeo2h2dtZG/VnelTCFpzt7wa+hiKR6+rm31qk5jhOzr2IaBSUiBwW9zbkgSbQJ0+F9M4rL60XdFmh38XDig883zyaLqjSCa9DtncuLkBxkk1ll6CHI+vNWEmLR4sUNubzFaex8bJthaCxjS1Ido+93GqQOLXJqPRYquJtLgBzPCN30ymsaai2JUr7oPZpRFc7SX8gVRz9MxYtype8evjxIWz6Kp1NYwEMrQCUrO7+rA9zd7ElxGmQvRaDeQBU+6Zyp1IWjqjFIp4sZToxP5l0j4gdaD6WGUwmhJpCykMEn5VzEDfEKWuHbB180FMupTVqmSptT7soQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS7PR12MB5719.namprd12.prod.outlook.com (2603:10b6:8:72::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 00:05:11 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 00:05:11 +0000
Date: Wed, 9 Dec 2026 19:05:09 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Gary Guo <gary@garyguo.net>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Boming Kong <michaelkongboming@gmail.com>,
 rust-for-linux@vger.kernel.org, ojeda@kernel.org,
 Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Yury Norov <yury.norov@gmail.com>,
 Boqun Feng <boqun@kernel.org>,
 =?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jakub Kicinski <kuba@kernel.org>, Alex Deucher <alexander.deucher@amd.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jens Axboe <axboe@kernel.dk>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
Message-ID: <axnstYE4VH72f6n3@yury>
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury>
 <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
 <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
 <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>
 <axguyyLV3E3n5baE@yury> <DNFLTFK1YXO8.165RSQU01Y5W8@garyguo.net>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNFLTFK1YXO8.165RSQU01Y5W8@garyguo.net>
X-ClientProxiedBy: SJ0PR13CA0067.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::12) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|DS7PR12MB5719:EE_
X-MS-Office365-Filtering-Correlation-Id: 037c4717-6b51-4e77-2962-08df56514248
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|10070799003|23010399003|7416014|366016|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: KwDPOIv9afYeDaSAnNJdKKrIelHajROgePeaMD6XPYYN9NTia7p607G5ERm0d2F95a90jiddOXE599qmgTMijpXMXuzSJfp9SJ3SfY5b1rLsVvmS6qm0/Mp8krzHoQPJNKBGctPjKFvy+kIZaXiixNcoXSjDUXvbL2upX5SLL5VG2wqGH0avNv/vCL8R6Ejg8nevSn2OxrvRzmFPniiiP199gnLQf7jGpQie+mMm1xdNEeiv/3a7AkxbYJhtXSBlwD6y/aA2BnlOxTaFyMwfuoKphm2FjQ+ZFyBBDZpU2GWn8T8uxH/SCTLy1tfhLyezJDJAOrdrX3KRAhCXSqEI1WwskQgWwlms730biKVxt2Vli/Mwh3On9I5j5MvCZaPn5G0w56TEIOxOiaqp3lbfkxe0NnZL82v9WW08i8AICzdui303j/a2+6EM8vCsNP5dYaNOv0B/E85mDY/Dq6w0IdM8wmQvD8j1jQO6CHFaUsAUoWXDy0ElYQNb+iL8IUPmYNtG/LYDnHed6AtopyUETGNGHcQsfz3UUaW8lvvCHC/aYucxWgOKFjluxchiGIVQCMSYhK9hAOzMn18Yo0ehkIlBfKWwi2da/bKvp2gdKvL9QPXwmvbLE/3NzhJZZNgFE8WnRbrdPn9VCMH0t5MtfhP3eT8rPfjKfnKiazbx0ls=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN6PR12MB2814.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(10070799003)(23010399003)(7416014)(366016)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dnNvdXczeXVNbnZ3REVzZm1xWk1PUmpaOHplQTc2c1UrTEVTQ1NKTnBzeUJG?=
 =?utf-8?B?UUN1aGJaNFVIMWZ3blJkOTRHd3JvVm5TQ2FMMTFmY0JncXhvNEcwbDB0MlF0?=
 =?utf-8?B?T3FIR0JlK3AwdXJmNkVWVjRUV2JFK0lGVmY4dC9xK0wyK0lrRUpiYVBJT2xV?=
 =?utf-8?B?M2xVdU8rZWNNaTk5MDQvRFM1dyt6TmhMWU1iaUh1VEt2K3hrY3lnRWFJVVR3?=
 =?utf-8?B?L2NZTExoaUNkMndjU0dNRkxqcEhvMU5jWEw2czFvNmZDbW14Nk1abEhVR0hh?=
 =?utf-8?B?bGlIQXlTdHcxaXd2OGdkcG5yMTRwZEJZemFCRG5lV2Zhb081eHBsb2dkQnp3?=
 =?utf-8?B?WnY1b2V6OEtsajFuTWszTXlqbytCMW5NRnpNcXJHOVlVQWdVNTNEMFZ5dkhI?=
 =?utf-8?B?L2p2VW9GWUVwRXpGUDI0T0ZmNGxVWEtmSTYxSDgxYUtJOUdCdXBMR0JtMEJk?=
 =?utf-8?B?czRRMEJZNzNUdkZldlhUZlFPNk0vSzJRWGlRdmJ2bXphY2lEdXpoVWdFL3Q4?=
 =?utf-8?B?b0YvK3psa1BpakFzTHNsdm13aldWVFJxYkViSVVzYTduYXFpaFoxOU5FQ3Zk?=
 =?utf-8?B?SW1TOG1jM09qeWhvZnZwSmRPTmFVWGdHczF4dXorRkxxeU16cnVLOWtndzJQ?=
 =?utf-8?B?WDF2b3NpUHp2ZTdmZWJMTzNHTWpRUkNtNFdWQWVTbzBydHdYZWc5b0ZBemd6?=
 =?utf-8?B?M2wzN0VCdEZad01xUUQydERETWVQeVhVSGJVWWl4SVBSbG9iQU5tNXpiVzA2?=
 =?utf-8?B?V3BoKzV6ZFZJZ1J4U2psc3dmL2RPVzJ2bHhvaUpQTlRidUd1aVJkVVpVamtI?=
 =?utf-8?B?c2ZXbHFmeHBIN1VVc2NjaExYa2toclJEa1NYell0NVhrTmpmWXpWLzZOSWVP?=
 =?utf-8?B?dVBXcURuQzlHMzQzQkJwSm9sU1g5RUlXNHd1Qkx0OWFmOUlTYTZoRmxOYStw?=
 =?utf-8?B?V1dDeXM5TlZDWnNWTEhhNnU3NWpFN0ozcDMyQ0g2R3JQaFRzN2FkZ1Q5MC9Z?=
 =?utf-8?B?OGpGQkNVa1FQQzM5WmhCeHVmckhoUXY5MDdZOU5QOUhvenlscnkrQ2lxRzJZ?=
 =?utf-8?B?aHZKVW0vWXRveXRDaFBQbkUydUo4Q3N2OUc5bHQ3UzM3OEVGMGFZV0xnOUV3?=
 =?utf-8?B?bkZsWGh1Ym5YclBzQm9qMXF2VDVlSWlvNEJ1OVFyV0ExMzlLczh0eDdUcjUw?=
 =?utf-8?B?QU5HRS9Nekc5UkgwWFFRclIvUTdpaVVITGNDUjR6L2ZyblkzZkxGYkVDTzFh?=
 =?utf-8?B?R1hRNmVSRWJzWXd2NzBCRzJjL2RQaGgwRWpCY1lvS0JkNHdERGVYd3dFMU9U?=
 =?utf-8?B?WUwrbk5nTms3YnBuVG9aQVI4eDZCZktMcW5zcVgyM0VFbVZzaUlHQitMYnFk?=
 =?utf-8?B?RFhEd2pLeldHd3FoVDdQVVZZUklPdEJHWDM3RGVhV2RnMm1mSDJHdVdXdG9r?=
 =?utf-8?B?UjRvSmUvWWxiS2hnR3Bpcm1mcS8xTDlMWnJNMSsyV0EybW91OGxHanUzbkJn?=
 =?utf-8?B?Y0dzOHFDc1owRG1rd0ROc0ZvcDAyRUQ5S2FaQlRHemZRQ2VXQzZ4dVdyL01G?=
 =?utf-8?B?andKd1ExeXI0V3dUdXBxQUNVc0J3OFpPVU1mTzRNeFIwQXc0NHpneEY1MWpJ?=
 =?utf-8?B?cXZ5VGxYTjQ1SzFpNUhtVlRuUmlFKzdWVnFmdUJoajltOFBGVzFqQkdCN0pa?=
 =?utf-8?B?Y25UeERpVlhwYzlaVlRuM0l0N1RtcWlpRm5ld3E1R1RVT2pGSmhRNXRaQ2FS?=
 =?utf-8?B?SkpuMnFzOU9ieDNGTUp4M3BhNHZOUG5JcGZEbUhlY0JVMG5GTDNtTGVMalVk?=
 =?utf-8?B?UTlZM0V0OTdMaFhabFNDVFQ4RG5YYkN0ZkNqUDhDV3FIdnc1U3RTSld0QmpO?=
 =?utf-8?B?S0oxay9WNkQ2YStlWlVLY3R4ODRCaHhxN09BYkdwekF1SC8waW9ubW9jcDgz?=
 =?utf-8?B?SWk4R2dEOGxqZHdQczAzOEpXSEtCVUxRT1NIeWk2SktlZ3crYWRtdU02UmRM?=
 =?utf-8?B?L1d4dmVsakIwczExQXo3UmIrKzJqeGY1cWxUS1NEdFVxSmN5YnVYc2poaXBW?=
 =?utf-8?B?QjRJZGFwaVZCV0xmL05YVklaa3JYY3RWZktyd012bXhSQUFTMFIrSXpKVS9x?=
 =?utf-8?B?Vm1lSzdqQzNlWU95U1RoVGRRUUsvWlFGdldoOHpwQnNnTE5WdnZBMm5Pb2J4?=
 =?utf-8?B?OHl6bllHc1dPRVZQeStvOVhLaVIyWTBLdThXK1V4QXVkY2lmaTcwejZvUVB0?=
 =?utf-8?B?S1ZqYm1BaDBNZEZzSVVBREJvZEV0TlVMamhZWGk1azJrMXFEV0swNzFrZTM5?=
 =?utf-8?B?U2RkQ2dUczFkWWJNNkIxaGlwRmFxMGxob0RaZnVvTDdsVFFKTnprbll6UVY5?=
 =?utf-8?Q?hTrtsuDlTX2x5HJROc37//pgkQjf4/kNtjBNP?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 037c4717-6b51-4e77-2962-08df56514248
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:05:11.7544 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5dKUQbrXaPCUZ4cXnZc6cIEfNn6tOuLZmK81hf52gWIAoxJ7YP6UoUnRNAAbuF+IIPVDFRMCpXjpC9cOSlP8Iw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5719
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:39:03PM +0000, Gary Guo wrote:
> On Tue Dec 8, 2026 at 4:22 PM GMT, Yury Norov wrote:
> > On Tue, Dec 08, 2026 at 04:20:20PM +0100, Miguel Ojeda wrote:
> >> On Tue, Dec 8, 2026 at 3:19 PM Alexandre Courbot <acourbot@nvidia.com> wrote:
> >> >
> >> > In practice, we currently have 2 structs with embeddings out of 234
> >> > bitfields/registers in the code, and zero pure overlaps.
> >> 
> >> Agreed, if those are the numbers, then both should be tagged.
> >> 
> >> ...unless we know they will not scale like that in the future. Perhaps
> >> Yury is thinking of other use cases where embedding is very common?
> >> Still, even then, we could introduce later on a way to allow embedding
> >> by default within a particular type for those use cases, rather than
> >> allow it globally for all bitfields.
> >
> > In C, embedding and even overlapping is not uncommon beyond the
> > registers description business, see my reply to Alexandre. I expect
> > the same in Rust simply by analogy.
> >
> > Let's implement those checkers on the register level, at least for
> > now. Then we'll revisit it in a couple years and decide if it's worth
> > to apply them to bitfields.
> 
> `register!` doesn't parse the bitfields any more after we extracted it to
> `bitfield!`, it simplify forwards everything to the `bitfield!` macro.
> 
> Currently
> 
>     regsiter! {
>         ...
> 
>         Reset(u32) @ 0x100 {
>             0:0 reset;
>         }
>     }
> 
> is just
> 
>     bitfield! {
>         struct Reset(u32) {
>             0:0 reset;
>         }
>     }
> 
>     register! {
>         ...
> 
>         Reset: #[unique] Reset @ 0x100;
>     }
> 
> So the feature should be implemented in the bitfield macro. That said, if
> `bitfield!` makes any of the checks opt-in or opt-out the `register!` expansion
> can simply add that.
> 
> E.g. `register!` can expand to
> 
>     bitfield! {
>         #[check_overlapping]
>         ...
>     }
> 
> while absence of that attribute would mean do not check.

Sounds like a solution. The other option is to invent bitfield_ext!()
or similar, but your approach looks better. 
