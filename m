Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6436606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 04:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AQylj1WN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 198F510E458;
	Wed,  2 Dec 2026 04:51:54 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013024.outbound.protection.outlook.com
 [40.107.201.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0C4E10E407
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 04:51:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ilaSaXahS0PmNg4UNamvN+bO9XSVPlsFuLZp4nZHAZ9k4nOFyKIdwuBMk8Y5+zJeGZbC1RBVY0aTl5vpfsl51nF48x8kQSTwok6ankKuwiTarRxcccOwf300dAhTOqcnSkM5KaavE9p35mEzmCqILkhB6hSM8OK5HKYj9AmDwuuM2lG7+5zUxj8Ky13+QEmyMNr73Emquw2ooEyy8In0osi3sr916rmfKbIdiMRDw7y3lJQL+QnrlnnMU6QJfonBdiHVb0s026S90Qk27DfWj2XFhhzegQD8CYT9PLT2R47Zk9l0yRIga9ClYuhGYTnjH//9Fj/QCEO/iO9/J7AJcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=onfKBEgc5HcSDape2rIASXX1aNYJ4OSj6up7iAjxIVs=;
 b=NXQhs0y71O3sokmlzTOszWWP4YRraQjsFDx1xtt7UwxrYecBP0wZ/rXJuFCwj0/0I8CHEPePoT3WZnIrPOuFRa/mpJ/MBbKPdyqq5TWWavgtV4UKZ+JeY4xHXr9UufioXKQU5z+9cywYl6xplheJrF79EEMyZDqNzQFl29CMPG8O/DDK6fnuEjfjXFeLDnZDQ3aDj31874J9XkyNhYgEvw1A8q1s6aZmO3XbmziV9FkuoSZToj5WzyAC4YWq3YPzJAJ/om7egVXhfzWrjQ8pzApI9H6oLRQ7PaoO75LxWpUlNBp0zhEeXogXXBy49SESoA6v96WrVwEV2cchK992yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=onfKBEgc5HcSDape2rIASXX1aNYJ4OSj6up7iAjxIVs=;
 b=AQylj1WN//xzaQvM9PCeYGDdCTc2VublrI6LN4yDembi6WO7qarF+R14f1IT1ftVWj+Duq8WpHLJn/+ZJ7kb65riTdKRP9k1HOQV2xpk1cCMRRJSQLsLxrEGHHSLtyi6xbD1gLWZJ1rxX5JLijxEBterXfSGY9AVz3kwF0+e9hA3NCiX1lbX1UbrlR8AQ2F2mfyFTmK8U5w3J7bBkif465z5ChJaNKS0WFEvZOr8yYtFKgNiuuIP0H25C+xmGw9CKrC+MNiZzc8PXH4MtDhV+fM8fPClKi7ZqDow8JymTNJeE3xqczUgv322BtWO+QGM8RZZ6JRfBpHXlwul4P+5Uw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS6PR12MB777192.namprd12.prod.outlook.com (2603:10b6:8:411::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:51:44 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Wed, 2 Dec 2026
 04:51:44 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 13:51:41 +0900
Message-Id: <DN9Z6QW7IHCE.1YL6CJGPYF3P@nvidia.com>
Cc: "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4 3/6] gpu: nova-core: gsp: logbuffer: add
 LogBuffers::init_arguments()
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Danilo Krummrich" <dakr@kernel.org>
References: <20261201-nova-r000-staging-v4-0-de45770a47a1@nvidia.com>
 <20261201-nova-r000-staging-v4-3-de45770a47a1@nvidia.com>
 <DN9GP2K1ETF3.1M0LPHV0Q5LXV@kernel.org>
In-Reply-To: <DN9GP2K1ETF3.1M0LPHV0Q5LXV@kernel.org>
X-ClientProxiedBy: TY4P301CA0077.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36f::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS6PR12MB777192:EE_
X-MS-Office365-Filtering-Correlation-Id: 312db49b-67e5-4768-9740-08df502ff664
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10070799003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|4143699003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: lLuYiu1wogQ3wcWIK6HonfoQ1hfnlk0OVu0McJPBv+IP4iXIGkr4QgjTDartSJIwb6B+fM+5jvUpSx8h4fjxlbrvE6MDijhZHMlFWSTouvrkG5jJbayD/GFAF9H9pJnknKNVAHycUINfl42SEXzTdfZF3HRGVCWSEXwHmRvISrdcx3VRTzC5mfii0PL1XYw+ivc1xieZMjnOAdMfWeZ3mmI6KC9F0g7qWd5wMaYJckyw9ykoYb0+1PL3oZPRt2H5wsC7/m7dqnveDaVQOHVk4BUYPbl4XojNSG53oSpP5fI59dbrICPyF1eETXWoAZwUYDQSVWKbmufNi36jwIg+AVjFS+CWMvZBCYhM1q/HOF9ZQRbknm3AHISIH/RUw2cKdpgbncCJrrs1GYxOs4Fy01GjsxlL6Kd2+CFaUbfj44ZZofwYSyHwS4O4dok4OG59kL4PQcYcI+9Fjf4EWED6g9Ji3Q+jcLnYRjkEO5sLt9AQaL9H9Yhxjq95ExDU5VLqQuc9XyEVmsU3k3nn+iFjyh001SfQJ8LyH8RUA0rjwupTh09uB0FD4wuLwdnMuz26XvUBYg2nuo5y73N4iVji196dHB3Tl+8rRd7fIfeYE+pfxlOjKre+xMaz/2B18NHnl/hmwX/N0RXMcFjQhGbHKrCICgW6oA9WHiCu5B7kErc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V1JxeVdMNnVRb2oyTTAwd1Y2cVpDM3VucXloMGdrUUk1R3VVR1J5TGxBOWls?=
 =?utf-8?B?UWFxbHhwRE5Ed1I4SzVodGdXZzJ0Ti9HemxqRmdFdElOQi8vQ0pzNkNvRnRh?=
 =?utf-8?B?YmlYNnY1TXJPcFBnZnFhQmFuZGR6ZU1VRHFHZTlyeUFrN0kyeUQrQkhhSS9X?=
 =?utf-8?B?b1BNT3BFMEQwRXZZZjVoaFVUbFUrS1NUQWlNK0hIWlB2bEtPeXE4aTNpM1Ur?=
 =?utf-8?B?UDJ5Tng5MGpoSVhxYVUwNmQ0WGZQL1dFT0szSUxZb2Q1ZTVaLzJrWmJnUWd6?=
 =?utf-8?B?WENKTVJTZ0poRzRWV0p5TUN3SGJaR3lqM1RBSmRsNGthUEhqRFBtbE9Jc3dv?=
 =?utf-8?B?bUJqOFhvNVdnRkhvSVFnUENIM1o3QXBpcG01aXJxOFBHbWoxL1RRYnJENy9P?=
 =?utf-8?B?cEhYbU9rRjdEYVg0TmNhcWJYa3NiTEttM3FtT3ByOEE2bkp6Y1NIMVN5Mngw?=
 =?utf-8?B?M2RMVlVZSlRuVUVraG8yWTEvNUxidlZzY0UyTmUramdtdnZzZVBMTUIxWlNu?=
 =?utf-8?B?a2FNU0tiQWtrL1ZUSUJQQWxkY09BbVdyU0E0dVJOMWxaQkZSQVZjVUJnVmxv?=
 =?utf-8?B?WEJvcHNVekVJaHNISHpKSkE1RXQ2SUVLUmNHVTNuM0pnaWlPZmNLWWRYSGpD?=
 =?utf-8?B?ZWh4R3lCc0hFR2VydTEzVTZUNDk3Mk9takl5ZFVpb2VvenQxQVQvMjY3MkFR?=
 =?utf-8?B?Zi9EOTR5RXE2cDhOb0tDQ3Y5c2NoakNaWk95TC9jWlJMVFcyRDlDMTdtbVRV?=
 =?utf-8?B?bFN1WllKWDd3TXRZSkNLNm0zbkZxb0ZFUXFWY3lraTIvRERGamdqUmtIMnA2?=
 =?utf-8?B?ZU1NaUNhU1JmalM5bUdZRWFXRTFPZVlPdUQrQndqRHFsa2gzdWJWVVJqVmI0?=
 =?utf-8?B?bk5IRzBMZVNtM3l2ZkdPUHdpdjEzaXR0a3hIWUVZdTI1bWhza1l6Q0RDZkFZ?=
 =?utf-8?B?MVI3czZLTkQ4cjRzY2ZyUkdlWHpMQ01HTVAvc1NMZGkxTWszN1d6VEY2V0lP?=
 =?utf-8?B?bVVERWlsU3FjR2NPTTJiVExOcVRzZTYvdEwxeDBKUTlCaDhodkhxNUYrdDZl?=
 =?utf-8?B?NXBDNVRpM0x1Tnk4ZlAxeFRoVG1RUXdqQThFQXhpNzBtaElMekVuWVdPUmxO?=
 =?utf-8?B?OUg2VnUvMFlPZENwbUpBcmVBaXBwM0s4bzBKVk1kRGVacklaeTh1b3Y0c0s2?=
 =?utf-8?B?bzVZVE91Wm8wQ0JybS9SeEpQUDFLc2dRZzVYSVMwWk9NVjVMZHFSYXlVeEdG?=
 =?utf-8?B?UjU1NlFxSFBUWG1vSk1vQW0veTBSb0pFcHdLOEFzdS8vd2pHd3l3RWlpb09P?=
 =?utf-8?B?bGMyenYxSW1kOFZTeCtocDZtbGt6Rko1dVh5SGRTaW93V2hLQVlzTUJIVmhV?=
 =?utf-8?B?dHNWNUtkSXR6d3R1VGhDdTJrenVWMS9UbWExS29jWnBpWGwveG1Jak9ndUZ1?=
 =?utf-8?B?WFhiVVFCV2xDaG5JMEpPS3dDTUZ1RDdkeXc0QUs3M0lUWDFOeFdsTTloeHhB?=
 =?utf-8?B?T243bDF2cG5DUFE4YzJZK0xQVmRlOERpYW5vNC9YNW9lOXFVQ3RhMDJ6YTM0?=
 =?utf-8?B?RU8wMXZ1Yld1T3BYMS9JZjJpQStwSWJNcldTMmxTZnVEc0pLS1liVTRPNGFt?=
 =?utf-8?B?QytOakYzdENhNi9mdmVMSU16L2dDcjNHNjcxZXlFRjdTMXJqYmFzZkhwYVU1?=
 =?utf-8?B?aHZIcndnVk5uMEdZTUFINkNWQ3NZUlhWTzNXampOSlJRRlE5ZFA5Qlk4am1p?=
 =?utf-8?B?TTJYbTlxUXZ4amlzVm1ESThZS1FaN2ZRSzdmZjVCYTdUN2hVV1k5Y05PWTMv?=
 =?utf-8?B?Ym1ObWNhdE9IVlBqYU1Vanp1VkdTaUdmSHB1TUFSM0RjWjhZQjJhZUdDZlYr?=
 =?utf-8?B?RkhMOThGQ3ZYWHM0c1p3alpsU1lHR1lrTngzT2IyQWRwRWNOdjg3Q0dPb3hM?=
 =?utf-8?B?YklYM1F3NVUrZ1lPQXQzTU4wQjF2b2xuTy9zR2RXNlJxTytQNlV3VmQxSXRG?=
 =?utf-8?B?QWlyajI0Mkg0WFE1QVB6cXBJeGtmVUZld25XSU1yVEVGOFRuMU9YV09kaktw?=
 =?utf-8?B?Z2lZM2g1Qzd6SEVPWlZtc0I2eGk5UXZ5RFh3MVpjZWpjQzRjdzhWa2N0STlY?=
 =?utf-8?B?RnJqbS94ZDRFMkdMS1RZWmpHZnlGblJMNXZXbm5qRVExeU1kdDY5ZklYd0xY?=
 =?utf-8?B?OE13UWdpeitwSUFvdHJHRk1GcmtaRzZ6SncxYXloVXQ5S1RpYjFnYk1tWU9Y?=
 =?utf-8?B?TjRTYUtzcTYxa0tKeEZBR0RES3R3YmVVTmhueWZxUEswRTNpTWladk52SWQ4?=
 =?utf-8?B?bEtRVXdSTVNjZXd3QkhRQ3BVczlwSWtqYS9wS0dmbXE1MTFZQ1VYQmxkRTBM?=
 =?utf-8?Q?4ejqI+ENw7fheiYn9vCJUtmSHXLwTsrG+bWOTJvF3zKlK?=
X-MS-Exchange-AntiSpam-MessageData-1: 9hoqaCqOOhpb7A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 312db49b-67e5-4768-9740-08df502ff664
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:51:43.9100 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lcIBtp7flhrDXyOjey2cHk5eKkc/6/Qi5IbX8aYICdnbhBQSGBSnso3Xp7VR+tOtqiA1WSe3z4yVEytgJx/7Uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB777192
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 1, 2026 at 11:22 PM JST, Danilo Krummrich wrote:
> On Tue Dec 1, 2026 at 9:15 AM CET, Alexandre Courbot wrote:
>> +/// Writer for the `LibosMemoryRegionInitArgument` array passed to the =
GSP bootloader.
>> +struct LibosInitArgs<'a> {
>> +    buf: CoherentBox<'a, [LibosMemoryRegionInitArgument]>,
>> +    len: usize,
>> +}
>> +
>> +impl<'a> LibosInitArgs<'a> {
>> +    /// Allocates a zeroed `LibosMemoryRegionInitArgument` array for `d=
ev`.
>> +    fn new(dev: &'a device::Device<device::Bound>) -> Result<Self> {
>> +        Ok(Self {
>> +            buf: CoherentBox::zeroed_slice(
>> +                dev,
>> +                GSP_PAGE_SIZE / size_of::<LibosMemoryRegionInitArgument=
>(),
>> +                GFP_KERNEL,
>> +            )?,
>> +            len: 0,
>> +        })
>> +    }
>> +
>> +    /// Appends an entry to the array.
>> +    fn push(&mut self, arg: impl Init<LibosMemoryRegionInitArgument>) -=
> Result {
>> +        self.buf.init_at(self.len, arg)?;
>> +        self.len +=3D 1;
>> +        Ok(())
>> +    }
>> +
>> +    /// Consumes the writer and returns the underlying coherent DMA all=
ocation.
>> +    fn finish(self) -> Coherent<'a, [LibosMemoryRegionInitArgument]> {
>> +        self.buf.into()
>> +    }
>> +}
>
> NIT: Should this be named LibosBuilder instead? Or since it's not exactly=
 the
> builder pattern maybe just LibosWriter?

Let's go with `LibosWriter`, that's the most descriptive name imho.
