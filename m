Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A3D606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=u6rsx6wV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D82110EB0E;
	Tue,  8 Dec 2026 19:39:15 +0000 (UTC)
Received: from LO2P265CU024.outbound.protection.outlook.com
 (mail-uksouthazon11021129.outbound.protection.outlook.com [52.101.95.129])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDBCE10EB0E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:39:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iskbQML9GZmphyvPSeiYxJshvnO7Y/c1zZyuPw3AgsGot74RMqK4RW+3rSYh+iGaDCDEelHLanhajMYXe+gD7oEAE8YG/V+13GDg+vkHQb5v2AoMerORVBM2XFvtCFmhZHQzOJBbpjY/JKfPLjK81GaI0tW+VyvCzdl2B4W5H32HsAtkg4Sj9tfKzIruO9P7wIfN5K62cZ4X4wHT4TIykXaGMNmM1LMJm1YILu29FnU+bWk5V8ZPCjv8tQ36Sx7qtZmBy4MMG+oBLMxzHAZnoUYKiP+I++KWOZQAwcO9CMiezIU8mJoi82a+x/Doiety/5Z60pRqBEa28n45TTYopA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TbcltNRAyOM4e6hAUiUTSXS5b1rnv/N4mnOZuEsLZKc=;
 b=aNsV3cEQHjDY5sf4k5GBWaJ9bb0Cg60Gf1Ue3hnVzfTVMihHEkwU+kFbOFQWgjk3WFRBhi7obnzST5tmFPFkE1wTVIZeCSJDXsGflfGYs+gVUw95PckYb5zM4mA/bKPeHGhxweMa3SBKCP5u9LumF85qAfvvIyoKq3faYZSiHDPZeMHpCa3iTfY4GewM6fQEiIydXPLlWyEfz3TADMstAIvRVVRRZNlqcBznwBoXIrT/DhmBIro3LSnrGxsLJHmUjCgCuUhMBwSmXSQFfbndHPIs/sjM1iexl5opfRaVOo+a22Lfcqc2dD19ZDwQj2zOjrlLaJlewdz+bowetEzigQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TbcltNRAyOM4e6hAUiUTSXS5b1rnv/N4mnOZuEsLZKc=;
 b=u6rsx6wVndfMp+y/XBlS2HFf54e64gJUsTfh18J/LMSuMR1816/UQneJG8pVKhtMGyP48bRat2hVgkvroBZ2IsOmKRpJNuUuUzt2yXd4kZifjinCU+7xMghaMqF7dQmD3l+9WdFHO6t5JqgHtUomZC8iC6nspJR2S4+qZMBzVM8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB7211.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1f3::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 19:39:05 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 19:39:05 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 19:39:03 +0000
Message-Id: <DNFLTFK1YXO8.165RSQU01Y5W8@garyguo.net>
Cc: "Alexandre Courbot" <acourbot@nvidia.com>, "Boming Kong"
 <michaelkongboming@gmail.com>, <rust-for-linux@vger.kernel.org>,
 <ojeda@kernel.org>, <gary@garyguo.net>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Yury Norov"
 <yury.norov@gmail.com>, "Boqun Feng" <boqun@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Jakub Kicinski" <kuba@kernel.org>, "Alex
 Deucher" <alexander.deucher@amd.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Jens Axboe" <axboe@kernel.dk>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
From: "Gary Guo" <gary@garyguo.net>
To: "Yury Norov" <ynorov@nvidia.com>, "Miguel Ojeda"
 <miguel.ojeda.sandonis@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury>
 <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
 <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
 <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>
 <axguyyLV3E3n5baE@yury>
In-Reply-To: <axguyyLV3E3n5baE@yury>
X-ClientProxiedBy: LO4P123CA0314.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:197::13) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB7211:EE_
X-MS-Office365-Filtering-Correlation-Id: e379a5ab-64ad-4c97-f568-08df5562eb0b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|23010399003|366016|56012099006|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|10067099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: NE70qmmCGIAvDxeHR8tY5iBco61SBcvvfcwvsZIFofc9rSOr3mELWuvX5X17rSi+DmXy7/QKhh/faE0TlpcskwhJc++y8xoqoFJUFBBFR3rAC5lF/MFlG90efgd1mc9Gdg7coOu2sg8OVEeCcFabobm0qw7joRtNZk0Ofg4kERVrTg93MO1PEHLtO5j6shJ5ZpM3HmmiEax0Kr2wzmsxXWgQsdZMzGjaUsi++kPUTUzXihDz8xTK60sEy5FNPsQUeQZN+XMQQqt3tDYIPNKjsi+6+o2NscQEuizH6+dc7q/ruGN/rI6RI0+6qeqvcWiM9Lu9WMSuQLHPpfoqtGCXRUbF/kk/KxcGSNRvM9RZtwm0ZDl/SRKnjxVucVmBRY1k2vIMQ0o8VlhtCPviXf631ccWYtqXNU/NQZtykfMQTSnBLEkVbjKfVlOete+TavMUC+i/xeNKLGDtfSkpUptU+Rhvrr6Hsy1oZPg82qYBhMd3aGFAQz7tvT4eL3lROWGzwhjca4zwB0qcb9n1KhN/oml2AVMA3bUgzp+rJG0prXeyTs9UCy4KrA3euK4PwDdRLLaw6niS6XDvqMItt0wnyJsMksvJDOwhlYi4elWfoQOln4XLz4mbqRO8YeLmWsm6060jrp+on2shNcCuyiTf70z3UbcMtEnGHKYmdpBOg4Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(10067099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R0JWbHlrbHNrNTVWd2pBWEZYSEZweFFseDVLOTc4Wk5NU1l1UUNKS3g5SFlT?=
 =?utf-8?B?eHRvWFpidU5MbWhWSHdRckU3MjlBTW4rT3VrMW1YNkIvbkdybDFQbVlLbUVO?=
 =?utf-8?B?NHlsQ3U3YmlZQVF5bHhib1g1bHcxSG9TRUJTcEl6THhOQ2wyTTFxYUVadXdV?=
 =?utf-8?B?R3YxUE9XWkp2WUNydEJiY2xseUFobHozam01d1dON3k1ZUpXcU5JU1RkZUZR?=
 =?utf-8?B?ODdod2JqcE1MS2IwN3o4bWcvN3J0ajhuV1NVSU9MNHl5QkJRT2E0eGZWODhR?=
 =?utf-8?B?cmJFSHA4SVBic3RyUFBtdjI3eFZYb2N5bENLK2w0UFNkV2lnTEM1cEQzWEQx?=
 =?utf-8?B?MTIydE0yUm5wUHRxRXdQcEtDMEFqRXBGWHZzUnRNbzhqNXBaakdsWklpUUFs?=
 =?utf-8?B?S2dScW5mbk9HL3JlZC8xNm5tTXJjblBNZ3dLZUNrOHNMRkJDNFN3cnZCKy9M?=
 =?utf-8?B?OXEzTHR6ZjUwbEliSmgxREVZL0ErTUdpWlVSdU5aT2xVNFdud2VCeklicm1B?=
 =?utf-8?B?ck5WMDFveHJ2dlhlby8yL0djTlRZRHAzYkNmcDM5Z2VyL0twTVFiY2Z6L0Rj?=
 =?utf-8?B?SkRUQ1hTOGVpTXVsZSt6ZlgvSkVsVzBTUk9hLzN6TnVBS1dYUmZsbDBZM1lF?=
 =?utf-8?B?UzUrdDBQb2J0RFRyVzdzeWtSMXhxUE4vbjVwZUkrbEtkVDJiVUgvMUg0cGhW?=
 =?utf-8?B?VWpWbVgvSit6MXZ4bTd2cXpTWVVRSkpHQm9HRHhYMDVoeDRseEkvZGowaUZT?=
 =?utf-8?B?bSswYWlaQ3QxRHh6T3A4bkwvS25GbmpyMzZnRFVmcVpOZWI2eDA1ZFMwSlFL?=
 =?utf-8?B?ZWIvak15N2JGVWFLTEFQZHBVc2lBQlRzeHI0djUyUFFkYmpIZEJTbmlvb3Vz?=
 =?utf-8?B?MGtScEtqYVVSa0dhMThKVVhYYjgrQXByeFcwaUJIOWF2eXV0M21oYUwyRnh2?=
 =?utf-8?B?bndFN2RzazdPMlFma04zRVdNZTdWemkrY1g1Mk9ReDl0WFpzWXd4VmFHKzIz?=
 =?utf-8?B?dk5acHIvYWRtWjZiRFFsL09US2E3d2YyVUczUG40WTd6Ymx4VTZqM3RZU3J4?=
 =?utf-8?B?Q1dIMGhJd0dhWnN5YlNKTU1oWW9SYjBWSXJ1MEs1VEkyaFFBNE9qeTg5N3dO?=
 =?utf-8?B?WGkzbnVvWUdyRU9EaTJscGNUR09jNitDL1VTcUpQYXYzUHIzUG9YenJVNzFn?=
 =?utf-8?B?S3dNNVlXQlV1TitKUVRkY1kvMlNZSnp2UkFhdmJ6Q3k1cUNxUisrdEVsTUEr?=
 =?utf-8?B?TVFPcGU0Z0N4NGxmZkRFY2FZSmlWZzlPWmk1ZUdmL3JVUmQ1SHlKMmNNTTNU?=
 =?utf-8?B?blg2SExad0h2UWU5cUpraklkZHpUQ2Z4NG44VlVZOEpFME1nTEhWYUpOTG5u?=
 =?utf-8?B?ZGt4OXA2M2RSaVJhWjZGcjk2T2I3dzdOK0hndjdjeFFNc2Q1NGhSalZ6Wnla?=
 =?utf-8?B?OHpSS05wemlQV2lxcmNPMU90c0FKdGpiOFJsdXJZbE9hVW5LOWV4VEd1ZGZU?=
 =?utf-8?B?OXpMWFJHbWJ1VUR1eGd4bUtXNW1obm85TlhTV0V2Q3dEdE5mWFJGM3FZQkl1?=
 =?utf-8?B?YkljRnMzejVJbndsVnk2MkpTQ1U5OHlIK0FycUZsR3B4ei9hTk9udjc0WVIw?=
 =?utf-8?B?dSs4U3N0SVEwaURQR1Z2M1l1Rkh4OXpsTXpscS9PSnZaems2cWhQSHpyRDhn?=
 =?utf-8?B?TlYyRmlOQWNrVno3dTdTZWk2L2hJaWJJWUc2WUt3eklNNi9YS2VNckg4L3Fo?=
 =?utf-8?B?TWtIWFBaMjNGdXlTLzVVKy9KRnU2Zlg2ZmlsYVJ6MStRMFV6RERIVUNnOW13?=
 =?utf-8?B?WnRVWnJ6c01PcVdQNEhtZktDdTJOcWdQTzVoaW1VaUtkTWVQYyswaW9OcEQw?=
 =?utf-8?B?VE1EZHovdEVPcmhqOXYrakVra3BCMFNGbnRlZXlUaTlCc0FSQ2FmeFYxNkRF?=
 =?utf-8?B?UFMvWUZtVloxSzlLN3NTbEQ4UXdWU1dpbnVEOEZqd3BFWnE2cTA0UzU5bDZW?=
 =?utf-8?B?Y0RzcXh5RjgrQU41cjZJR0lLdnZQNDdVTEM1U1ZQRDFITThkYXBsbGZxZHZV?=
 =?utf-8?B?RXJRWnRWVnp2N0NISmhGM2w0SzExNjlBZVdyZVgzRm9Ra0ErQVBURGhOUEM0?=
 =?utf-8?B?eE4yenVwV3kvTnd2NnhLMGk1c0E5a3J2WlNraXZEV1VKUkJxcWR0anBycmhT?=
 =?utf-8?B?ZTcvMzVyRWVMZ0VqTGhjY1RrYUtaYWtlY0pWNWNXZnJZeFh4VjZFZ2dDQ0VX?=
 =?utf-8?B?VU5NVlJGWklqUUo3RDNRUlNVQTRTMDl0SG1sekVOcjNrM0lhc3RxQ09kUFpQ?=
 =?utf-8?Q?B9M8CxOW4A9lhxxNeY?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: e379a5ab-64ad-4c97-f568-08df5562eb0b
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:39:05.2676 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vjcZb40x6+HrNElRRtn5yRbILrSNcJpay8yHcRZiyWryTmdX7FVmu2k4oxEnDnLSNIEgYRHtcTRtKDun1rUBmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB7211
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 8, 2026 at 4:22 PM GMT, Yury Norov wrote:
> On Tue, Dec 08, 2026 at 04:20:20PM +0100, Miguel Ojeda wrote:
>> On Tue, Dec 8, 2026 at 3:19=E2=80=AFPM Alexandre Courbot <acourbot@nvidi=
a.com> wrote:
>> >
>> > In practice, we currently have 2 structs with embeddings out of 234
>> > bitfields/registers in the code, and zero pure overlaps.
>>=20
>> Agreed, if those are the numbers, then both should be tagged.
>>=20
>> ...unless we know they will not scale like that in the future. Perhaps
>> Yury is thinking of other use cases where embedding is very common?
>> Still, even then, we could introduce later on a way to allow embedding
>> by default within a particular type for those use cases, rather than
>> allow it globally for all bitfields.
>
> In C, embedding and even overlapping is not uncommon beyond the
> registers description business, see my reply to Alexandre. I expect
> the same in Rust simply by analogy.
>
> Let's implement those checkers on the register level, at least for
> now. Then we'll revisit it in a couple years and decide if it's worth
> to apply them to bitfields.

`register!` doesn't parse the bitfields any more after we extracted it to
`bitfield!`, it simplify forwards everything to the `bitfield!` macro.

Currently

    regsiter! {
        ...

        Reset(u32) @ 0x100 {
            0:0 reset;
        }
    }

is just

    bitfield! {
        struct Reset(u32) {
            0:0 reset;
        }
    }

    register! {
        ...

        Reset: #[unique] Reset @ 0x100;
    }

So the feature should be implemented in the bitfield macro. That said, if
`bitfield!` makes any of the checks opt-in or opt-out the `register!` expan=
sion
can simply add that.

E.g. `register!` can expand to

    bitfield! {
        #[check_overlapping]
        ...
    }

while absence of that attribute would mean do not check.

Best,
Gary
