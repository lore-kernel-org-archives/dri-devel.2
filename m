Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ADF606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=0JcAca/B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBBC310E2D4;
	Tue, 15 Dec 2026 10:18:31 +0000 (UTC)
Received: from LO3P265CU004.outbound.protection.outlook.com
 (mail-uksouthazon11020085.outbound.protection.outlook.com [52.101.196.85])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 465EA10E2D4
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:18:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XlrLb0bT46Y/0j+cK4JNfW86Oal6NzrLqMpU9tgSwy69r8VUn0aUC6qUN42bqFEStZEyFw/awc5/Z+073tc1+62j53IzWNPYsydJ84BgAmsnJW/w5lrrnHngy3l4A4gQeY8nkj30KcshLH5zI4CH9bqyYhcLVTtFi4LwtaeQpAi65CMr6Qj8Ubr76gfciYB7WeB3ySyUEl5K4GaAqIZreJMFyXEsiFVFGQUjkGnIQlnixXiu5toN91Z9rG02G1LrOJyYP3x/0ObN0XJuVzrYUj8CUDFCX7jEIpf0rww9HY69tWf6RDjnTTAxmFx+iXk4OlyRN6rVDKVnuKXApwaewQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n869z1YecrQCjhKxT1N0E8WR4cNLM3A+LUMkaaWI1WU=;
 b=Vb3xPhjXkZYT/B1ZercP63gOcGigenO2JyRmZVaVCVxzM8hMyylrHwUqlHaOrqgTkI3zpAb03nE50BS26B1B6rR4MrzXG0jVpPDwcGKdZheBFhLvLs/Yo1tOHyV0dvEx+1FoqPeZPco67XyAFng7K17vZgmFhUtZajS/BhcI92cR7z4C54zfiqHtwfcYaA7L3LHfTNukC3ViD66wyQ3P5m7RiDfY5LYs/mQYG/0pSTen9G8rwCA2S4NsxPiD5tqKM9+uE6oHBq5zj3c7CuvWdxpXoNmbQ3sYo4K7/OPsrC0H44Tafp/c8/ARQ/ju1rqLN8uPtJ1ka+Wd0SLWzvPTtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n869z1YecrQCjhKxT1N0E8WR4cNLM3A+LUMkaaWI1WU=;
 b=0JcAca/BW1lcv3RqFM/X4jgjyRQ1dr70x2aI+qlXBdj/rHcbVKmRX7nAmpvLlGmwUUrIhRw1zMOgal8N8YxHqE4//Z+2CoRTJx65lp8/tPtSkQ/YLKtySNUC/d9e9CNxwXrBQIcAMk4w0NpbAA4qWuKgYEzCrr4luuuiGE2Oej0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB5715.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:261::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 10:18:21 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:18:21 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:18:20 +0000
Message-Id: <DNL89XJ5BEXE.30CL2MUW3OYYX@garyguo.net>
Cc: "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 "Gary Guo" <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v5 0/2] rust: impl_flags: add convenience functions
From: "Gary Guo" <gary@garyguo.net>
To: "Andreas Hindborg" <a.hindborg@kernel.org>, "Miguel Ojeda"
 <miguel.ojeda.sandonis@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
 <CANiq72nY67-QtPn-L9d=BLaVYvg+dS6fyV0btCjiad3LznukzQ@mail.gmail.com>
 <87v74vor5u.fsf@kernel.org>
In-Reply-To: <87v74vor5u.fsf@kernel.org>
X-ClientProxiedBy: LO4P123CA0402.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:189::11) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO0P265MB5715:EE_
X-MS-Office365-Filtering-Correlation-Id: 9624568c-c298-4ebc-a827-08df5a94be97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|366016|7416014|376014|18002099003|22082099003|10067099003|261022113327099003|261022075727099003|261022105027099003|261021135927099003|261021123027099003|261021121427099003|261021130227099003|261022115727099003|261026140227099003|261026130827099003|261026121527099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: vFOD9mhf/WmBCD0Qmk8nhUO5rVgvOtchOoKP6QTr14KG0010cJqCtmUAgHxag16Uh5ExBNLd8voxwzocnWpuFZHt44IrKUPCr4nPQ3p5TwvM1U4TJKnvlxmCE1ELFOylc0PzxT8p5eOSv9UtWdzBKPIc8eu29ZlF2AErM0nlGrGB3E/L1616VQS5vJSARH8ALMuc6GIv6IUpow5JZl74S3UN4CWLMNZM0D4XnFgvKLl9j8tZuKelwrFmWfcA+OC6lgO9jR9efZWo8ax0DIdxYjFFgtX9y9ndwwZst8W/qUW2UwHxUUVCi0TVnI0/lLUNEDtPp+Cke3IED2P/k3becpzbP4VnZfc1EQfOdyithl4jNGBMIcxdFWod0b82fr/3vsCiQqDl0b8ZBxM/xsf4Xf0jXECGT2LBXJ9W5nYZKYJVgkJ19woalTcJxl4XUYrxFjzjfxOrGopl0gWJqmnk7f17h6sJZIMeoPQVMAS/ql1VETVl7VuoS47MDw5A5KvqCtxcC3JS5RW5+Pq0VJHhMO5L55FXwa2et9gF/ebE+tCCl3mBlgTozII7olyHI7qnEL+ASHgjx3oRAt89qNjVokkkJv6Qj/RIBrXBWiEGoh81aeuXA0koOyA9MLdUm2pQMDkohUuSeABun9Nr6SaAov7McXqCc21ODSzz5we+qPw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261021130227099003)(261022115727099003)(261026140227099003)(261026130827099003)(261026121527099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZTM4TDBwUjlSU1R3RDkvWTJ6KzNxY2V3TWZQbFg1KzFLZS8rM0ZRMUhxbGZE?=
 =?utf-8?B?c2JQWHpPek5tYkU0K29aOTRWV0FuZlJOT2pzbHBRZnVYMEd5TlhEMWk3ME0z?=
 =?utf-8?B?eXRBb1RaQnhSTDkrWHdpQmovVnBGdkpFSlVQRkN6cEMxNG92V3ErZ1lLTFBE?=
 =?utf-8?B?TTI4QkU2UmJPYUNzdTBIQW1ZdithR1lVcFJHZUV4SDJPQlQ3aGRIWDNsREVM?=
 =?utf-8?B?ZVlkMm1zcThnUitHYXRKVUg0MkRzWDlGQjhveFQ3amNLdDlUc1ZFbS84cUFZ?=
 =?utf-8?B?U2NFVFlIT2V3d2lENDl1RWdaam92cHlucnU0cUs2KzJaWE1qczhiWGNQWE90?=
 =?utf-8?B?bmU4Tnl5Q2JxY2JEMG9xRHZ0ZFB0bE5yRlNVZDgraTlxRXluZ3hseitWMHNW?=
 =?utf-8?B?S3l5UUVhUWZTTHdOei9pYmNCT0RFME1QUkQwVEdYeGF1S2t5VnZENHZVL0hB?=
 =?utf-8?B?bnNXOVZGelZILzhUNGRMQWozRHRSWlRwUzd6bU1WVlY3VlZ0UHY3QmRTMXBM?=
 =?utf-8?B?ajNvYWpxcVNtQ2kvNngwcEI1MnFtTUtyZDZ2WXBNL1IrSXcyNnJod09pRTZi?=
 =?utf-8?B?eDNhOFNKcFJCU2V5dmwwakt3Z1FTeWpLWmNmWS9kVTFuK3owS1ExeEYvM3hN?=
 =?utf-8?B?VFkzOFpCeDVyNUJ5QndwbFpXNmlKV1pHTytJc0N4anZGMUdDNmRDV1c5aEFM?=
 =?utf-8?B?WGthdldXUjAxVEtjWFpWbThRU1M1RmkxVnl1MVZoZDBuVU9nWlFuQXU1VzNW?=
 =?utf-8?B?c3FrOHdXaUtRZlhEL3ExVnFNU0U1WjIvTDQ4NEplTXlFVDRST05yNDNwZVVa?=
 =?utf-8?B?VDZVSllKWTFZTmxNelpXS0t2LzJUTHFQc1NBUlNtYkt0NEVCRlFVZ1RDeHBp?=
 =?utf-8?B?bDEwOENyaWRPMzJTY3pPOEhFcUY2WTJhbUc3ejZCWkNVNFF1c1d6eE1Ta2xu?=
 =?utf-8?B?bmY5TjR5dDA5K1B0YU5jMk5acyt0cHRiV1BFSjVyUTB5OUVXbDBvSUJCRHpQ?=
 =?utf-8?B?Tmo3N0UweFd4MnQyV0JFa1lsNVdKWk9XZnNBTDZSS0loMjlLa2tlczZQUE45?=
 =?utf-8?B?czA0WVk5MkorRXZFd2d5MWlkMzhxTGV3Y3RpRFlMTlZ6dlZUWGgrb0VIYWh0?=
 =?utf-8?B?ZXlZaHkvZDFhbVp3c0tkb2VYRjdrUE13c25iRTNXQlVDdjdSU253VDZ3NGlw?=
 =?utf-8?B?blRVc3NYTXY1eFlIS1BRMXZ4TVdRdW5CdUYrNm1abGZ2dFRFMEI4K3lUZTly?=
 =?utf-8?B?M1hSdDVFZTR4OGpIVFZrSktGN3JsUjVzaWdMaGJUZ3VkNlBHMjBnT2k4ZGZz?=
 =?utf-8?B?K0p5SWlNNlBneXF5N2xsdWtPUjBUeVk0cXVjSHZEZ1ZsVVEvS0xNWWs2Ukxl?=
 =?utf-8?B?U2gyWE5QeHRZSitabkR5U0gxUE0zZWkxRHFrRmhTTFJuYm1EUUx6TS8xd2JK?=
 =?utf-8?B?UERLWDR4VDMzdUgxTEFlaUZrYnlObjNEcXY2cDVVVS9DMVh6UVI1ejZ4ZkVT?=
 =?utf-8?B?Y2JiNTU1VEdrT2JYMzhyUy9uTVBJa1gzSURhcGdaaitYTFQwUEZkbFNMam4w?=
 =?utf-8?B?UTdkUVlKZ2RNeVNLVDNyS0tjamdkZm4xM3RXdWd1ZmdiWkVFZEphdGtubm5O?=
 =?utf-8?B?c2l4anRqY3JCc2dzOXlMd2JDQWFhN1BuZkJLeGQwcGJIUGdxUXAwRTJUd0lo?=
 =?utf-8?B?L2RHWDdqSjhiSkFoOE0wa3FQSVVMRUxITVRrbUY4WVlGUEFCV01ic3BtY1RJ?=
 =?utf-8?B?L050WDBXdGdFUXlHSEx0bS9JMTBxZkhFd0RQY2F2b1M3N1BGc1ZEenJPZDlz?=
 =?utf-8?B?SkVJT1hRWFRwU0tNVWp2N0xna1dYZ1VFTHBpcWhBckFjeTlidU1MZEZuRXZ3?=
 =?utf-8?B?VWhWZkk2emFlNzNDRlBwdUFIQ2NPeU13VCszMGphVkIzdDduUVdkRDZ6bGxF?=
 =?utf-8?B?SXBqa01hZlVsYUgrZVlsZE9IQ3U0YkszWjN2bTV0VEVzUFBlUjNWTDNKSU95?=
 =?utf-8?B?L2FyNHNKNTZsRTA1RTlTc2NKZ0QxekRtdjB2c1loU2lIclc4eGJJMDlVSWE5?=
 =?utf-8?B?YkpTUVgxTEtnWVJVV1p5SG5xdWh0T240bTRFWFcySmlpMFpFZkxmUHBiNkR4?=
 =?utf-8?B?Qk1lU09vaFlhQ0JmL1FGN3NCV1FWT3dIQTA5b0NCUzZRUDF5bk1NSUllUXYv?=
 =?utf-8?B?L1VXTjFYT2ZhWExoZ09xWjRjOWdXN3lFUWpTMXkwM2lHclBiQkJrdjJ3b0dZ?=
 =?utf-8?B?QTVwT2JxYTM4eVBZMEFUYU5hYzBlU09HTURZOUIxL2hRYkNGaDNyU3RVbzhC?=
 =?utf-8?B?b0VGaGpDc2J3MHRtNWVzSFpzcmJHVXB5czBpSG1WYTVkbi9ybmw3dz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 9624568c-c298-4ebc-a827-08df5a94be97
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:18:21.0547 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m/v7DHonXKrmGft1/NYmtNoA5KNrWHDQ/i7vU0c22FUbk+5ITmKKsBxOThOWFUGh807rLD3TJ2pZpThRJ75sNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB5715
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 2:47 PM GMT, Andreas Hindborg wrote:
> Miguel Ojeda <miguel.ojeda.sandonis@gmail.com> writes:
>
>> On Fri, Dec 11, 2026 at 1:09=E2=80=AFPM Andreas Hindborg <a.hindborg@ker=
nel.org> wrote:
>>>
>>> Add a few convenience functions that make it easier to work with the
>>> `impl_flags` module and C APIs.
>>>
>>> These conversion functions are useful when assigning flags to C structs=
 in
>>> Rust abstractions:
>>>
>>>   let mut lim: bindings::queue_limits =3D pin_init::zeroed();
>>>
>>>   if self.rotational {
>>>       lim.features =3D Feature::Rotational.into();
>>>   }
>>>
>>>   if self.write_cache {
>>>       lim.features |=3D Feature::WriteCache;
>>>   }
>>>
>>> Or when providing flags from C to Rust:
>>>
>>>   impl<T: Operations> RequestInner<T> {
>>>       pub fn flags(&self) -> Flags {
>>>           // SAFETY: By C API contract and type invariant, `cmd_flags` =
is valid for read.
>>>           let flags =3D unsafe { (*self.0.get()).cmd_flags & !((1 << bi=
ndings::REQ_OP_BITS) - 1) };
>>>           Flags::try_from(flags).expect("Request should have valid flag=
s")
>>>       }
>>>   }
>>>
>>> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
>>
>> Applied to `rust-next` -- thanks everyone!
>>
>>     [ Used `?` instead of `unwrap()` in the example. - Miguel ]
>>
>> By the way, while reviewing this, an LLM pointed out that `all_bits()`
>> (and thus other methods too) didn't behave as one may expect with
>> `cfg`s in variants. My first impression would be to expect the macro
>> to behave as if the line was manually removed from the `enum`.
>
> That is unfortunate. Did the robot give you a solution suggestion? I'm
> not sure parsing the `cfg` attributes is viable.

// Viable if we use proc macro :)

Best,
Gary

