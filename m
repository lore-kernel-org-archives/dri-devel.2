Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66D4606A68C
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iHZk4B+N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E14610FDF6;
	Tue, 15 Dec 2026 11:50:37 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013030.outbound.protection.outlook.com
 [40.93.196.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2A2310FDF6;
 Tue, 15 Dec 2026 11:50:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ws6tIcjsLvAjR5PmYmjSphLnTC5pkFS/15BNkrji5ARmvYwUs4Toe36xAbzzffP3PHJ7ipXpFvP7zDcrlK79wXKtoApZZkzGGN+nTIESZqe4/DR84guxlLd7SqL0m0t/poPPBgyYmSlbBYIGwCY/D5LHsCx6BhBo/5rB2Do8RwzzmcMxDvfXnmF6gK10YNjv6zK8QJW4FJr6f+buvto7mlstDp6Uw1KQPUCDCyn58nzkAGscOqpZvxZ7w9/SAS79PUOQU8FaIhw2RbedjzVZ40K6y1pkGy/4l6ZEpgYibs16YHt0JYFIbAhK3MN9GDfw/IVNZePuu2HG3brhVpk4yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lCpyaEsiZjz7av2TTPVU8HpiSTpFtlHopRp7bRCt3zU=;
 b=TEgHk7q7hr5935x8Qe3tVL5GGUt8LJqxzadYyModMDB9GsBQAaCDq6mIoZj2JAuy9c062XiPE0QUSrwUS3SdiAOnLJs7O9b9eUlRadiPgsSTh1+58DT3zoiE3oG11P0LtXhcWCexdNUi9xzfTp5XoCevDJaNOXlZSSTmKd0CATYK4tPK43ety63TVGU6IDkoBZGY5q/+ehc6HhCooRs7SEEVxHVm4R8GdRqEQOjMTYzTrxYhVWu2p7FUq53pOvOSsDxh4WiWdt8XtnHrpd3mYVmXLGFY7fUR1JZr4yGkqhETdQ3jgn9VwCdUVr89Q8M5uuk2mMw/B4OMcudwRr5zTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lCpyaEsiZjz7av2TTPVU8HpiSTpFtlHopRp7bRCt3zU=;
 b=iHZk4B+NpTXs4YlxhaHGcDNn/CiirXkg7ozvG5W/NeDaCkQqp4vYGXzwX3jWp80BYg/2idSim+sIIHFhz6liyYr6Tb249QHiMVbreg4M+dCbj3y18WVz0r2PrvjGZRMZgsi9z+JDzf44JPqSz5RXWzEyQ13XgEx/xF9V8HlX351EQ+Os9FKC7T9X+YkmCZDdkspk0636I+vv+dWkA1qLPYYrKLMB7o4L4/mkXXFJxOGFwF1ROEUz6otcIeWokgfMviGXfMXQkoU+QEtu4la4G93UXqepGMKN04h0G6ObZ1dKr0MCiuWUWQLiZyVYw4S2BbcsgU0U3mg58PnHJ61nQA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CY5PR12MB6204.namprd12.prod.outlook.com (2603:10b6:930:23::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 11:50:25 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 11:50:25 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:50:22 +0900
Message-Id: <DNLA8E89HX8P.OSOI9F1P2QOX@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng"
 <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "John Hubbard"
 <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi"
 <ttabi@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 03/17] gpu: nova-core: gsp: add the GSP_INIT command
 and its reply
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-3-0b869dcbefec@nvidia.com>
 <DNKF2NMMQN5G.Y8YU6TIZ6R4F@nvidia.com>
In-Reply-To: <DNKF2NMMQN5G.Y8YU6TIZ6R4F@nvidia.com>
X-ClientProxiedBy: TY4PR01CA0046.jpnprd01.prod.outlook.com
 (2603:1096:405:372::18) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CY5PR12MB6204:EE_
X-MS-Office365-Filtering-Correlation-Id: 34cc8b31-0702-4a4a-a462-08df5aa19b2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|7416014|10070799003|18002099003|22082099003|10067099003|261009223027099003|261021135927099003|261021121427099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|11063799006|4143699003|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: UsPHG8vP1LCWk261B80gfYNX2cn+hy0f6pvGw42OwT3bvoo5tiMytL3WsjTrsgGfFOYfzR7Reu9NkKSNV1Y0nyM1mIdbgM9fQbUzuV6MIS4kgVYzX9Sjs6ULWxUYOCEx838FQ0kR13MSBcFYXz/0sOV5RazThCw7pXdwY2q4XP/Z+NamPoUYIN+EylIWGiVoihlP8UcLddnNHDFaQ/NXJDlzLhW5YHqem0e4rdCcWjt6aLdoBul15uZKYBAK71Zqv6mdqlpyuY4isjJwXU4wVM3R+MZ5ARgXwR6MC+AjIluZmFT4PzuljnUmVPaiTFkmk1WKNoIIS/d3aSOfvTZmDlVyuOH+ID16wQFxUUn6YV+BMIB6oA8MHttIszshJe0yfeV7RMbzdilQu15qCGdB/hbjbi1G9g28FcV6UOlp7ns6la49zq7sOUnTg1VFjeu3T0sHyvGHPFo0K4La3XZ06nmNS/ChSC1YW2QTVcx5XG6tcr73pacExybaSrwMDIdGBlfIUoeIHWfYJsSPewAZCKsPtvkNKuLiz+UVNWXHwiWDBAtD8beymc63BUlUkYm+CSZQVFJHsJdMu57wTnR0fnDhhYHCXmIaLG+2y2LRNHN8lSisEnrIKZC3uuocmQ40u+VrOnnSwT/kF7N5hkQ7rnJRzr+hLEToRgrRjSIcg2g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(10070799003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(11063799006)(4143699003)(56012099006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R0RwMEVlSGVhYzBsVEhCczVkYVNjZHR3VUNpREFrL28rT3BRdFNKeVNSNEFr?=
 =?utf-8?B?a09VSnA1allNNTF1cDRjaHZKTEZzY0d0QzE3ekVpYjZ4M0lSbUJNZisrRnJ0?=
 =?utf-8?B?Nmt5RnF1bGFPZ3RzNUVxNFVkODhvTHUzaWlvMDdKSHpJUngyT3AwblZ3ZTl2?=
 =?utf-8?B?SU9PTXA0Y3N0T2ZTVkZCK3pHS0FBR3JJcnNHblZPd2FmVnhYMEtMakpvWFFQ?=
 =?utf-8?B?M3FtVytNSTZpQTlEZjdzZURXYTArdGpPc0tNQUgyajdGR2RsWjZLRjlVZ0E3?=
 =?utf-8?B?V05uUksxU2o3cUs0Q2lVMzlqYTFCRjEzK2pWNE5MOUI5SDBqUDZHcHN4Q2l5?=
 =?utf-8?B?MDNlbEo0OU1nTUlTcmthdS8xOFY3Vm1LVitCSTZodVROSDRoeGV0dVk0UlFp?=
 =?utf-8?B?T0R3M2NyRnJmT3NURVUwUWladGtIYnRwSkdDZDJxbHBQQjJDMlh4ZmlleEF2?=
 =?utf-8?B?bGY4T0IxakwzRnI5MDZjMjM3YmNBb0RsYnk1M2U4Q21oRVA4UCtYTVh0NHFH?=
 =?utf-8?B?b0F1eW93dEhTb2pOZ2lRWS8yQjNDMFhLaUN3azBoYTBHNTJacXVQSVlsYmR1?=
 =?utf-8?B?Y1IrTFZnZGQ4ODJwakFXRzg0Z0RZRXljMGQ5NEllQ05XNktPUWd6blNpQnZi?=
 =?utf-8?B?bW5BR3dVMG9jYnlSVnlwN2I3M3R6TlVtSzdjYlJzS3AvbTE5SEFDSnF4NUZw?=
 =?utf-8?B?T1dHY2ZEZElpSjJPUjhaa1dSWElrUTBTT2NEQ0N5Y3JpbXZuSXZGekxQMHRm?=
 =?utf-8?B?ZE1OUkg5ZXVVdDZpNERsSkVNZUtGams5K0JlSGJmMjVzTzM4bEtRTk5TeThl?=
 =?utf-8?B?RStrSGpVelg2Z1F3THN1MzZzdU1wQ2R4dmdIcU5idi95d2FIWkxLOS9WY0xE?=
 =?utf-8?B?aTZlUlM5TDZhSk00SW9YRERiYTBWaS9ObHoxWGtZaEFkMDVHUGZVbTNVVFFV?=
 =?utf-8?B?NXZCUGhRL1BwaW9JUlpPOS9pcXRZT3lvc0s5TE0zSXdFa0IvM1Zaa0lyZlhz?=
 =?utf-8?B?RkhlbjZNd20veGpDTVNlY25WVElVVDE5U2c1RXE5NFdTUW1xd2VCZmpKWGJR?=
 =?utf-8?B?NEluS3U2UWs4WFlnY291aUpFM0tSbm9oYXRLVEhlVXJNQ1pmd1kvUWxqWmI5?=
 =?utf-8?B?a052WkI1MkZUTkJMQVRielQ0bWNCZHY5em5nVHhTNWN3UkloK3g3VENGZ1Zk?=
 =?utf-8?B?ajRWdVZsOGJwTE9naGQyZk1lYXMwVkhzL1daRzQzYUxYMko2TXBUZ0xVSDBR?=
 =?utf-8?B?TFZROGk1SndGdzRoRWpzb2dYQTRneEY3UTkwdXMrWDRGbk01dy83S1JCeWIr?=
 =?utf-8?B?aythcjZBQlp5ZFpab2VWam5FV0g3NVFBUEFiREt2TGVrdHZkVVNUM01SN0lF?=
 =?utf-8?B?VzJpSEpraTk2bWdWRTlxNWdnSkdyWm5qU2hjRkk2cVhZUkF4Z0dic3pxSUls?=
 =?utf-8?B?RlVUWHp2UXVnRFRYSG5maWVFMDZ0RUw3d0h6ZDlraU5mdUNJNGVlRzROcHB0?=
 =?utf-8?B?Y1ZEdFZpRkx0UTAyWTE4KzQ1enBXWldUMWlpWjdzaDF5N3lQZlJ5bWlTaU9U?=
 =?utf-8?B?OHdBMHc1OU4weU8wY0w2MGlrN1R5YlhobElDckRCUHprLzRoM1pvM2hQTGxl?=
 =?utf-8?B?elJrSXdLYlpUbmhhZkxyMmNlWEpxWWpvbi82SytmQ0wxTkd5VzNRQVNKbWVj?=
 =?utf-8?B?bnpSNmEyQnlwRGU0ZE92ZkVyRHFtaHJYNDhISFVuQjhNTkt2T3BRcFl5ZWhw?=
 =?utf-8?B?ZUR5WkpVUVNSTU9YVmNSOXhJeVE4eElsWmtwelp6WW5JNFFTZnJPaTRRdVFj?=
 =?utf-8?B?dUZzYmw5Wis0K3hEbVB5N2ZneE13d1hlVy9OUWw3dEg5RVNsUkIyemxoOFVo?=
 =?utf-8?B?b2w1dU0vT1JTeDZXK3hZdHdjbys4N013TjIySGJPVmdWa2dCdDV3MXY2MkxS?=
 =?utf-8?B?K2JHZzY3aHdRNWlSUWZPQlZRYW5wcHljVjZrYWVRY2c5RjgyZGViYVNpcVFi?=
 =?utf-8?B?a0NGZVNtK1RQU05aMVhvL0FNb0RlU2dtRjlPYjZjWnR3RFphR0I4QjQrN0xI?=
 =?utf-8?B?cy8zSFhUaW9icDZGSXBiT3pqRkZNYlZBNFhMdk9uVFhkTnJ0dGUxakVjS3oy?=
 =?utf-8?B?YjdxRXpvVkNpL2hSS3UveGd1aWtEYzNzNkREWFhHNVc2VUx4MGxuTDR5cm83?=
 =?utf-8?B?czBlK25sZWZrMXJTSGZSSnNNMlNmUGlrZzVSZ1FXTDNianV0ZGxjN3FIc1J4?=
 =?utf-8?B?N1F4MStRMmxTNkJ3WWxHeUNxMXU4UHlpT2tWaG9RS2VrcFZUZk0yTVkrQktX?=
 =?utf-8?B?VjJLNmJueGV5aDZwNGtpOEh3djBIM1FmdjBHMUsyZnZsZnNFQkhYNW53bWty?=
 =?utf-8?Q?ZvX5M6xEIHEYKydkMs9WWVv/Oo+ZEvhct6Amj+f/4Khca?=
X-MS-Exchange-AntiSpam-MessageData-1: +m4uPLpdgUPuNQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34cc8b31-0702-4a4a-a462-08df5aa19b2e
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:50:25.1853 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hrIAtzQPXMBuxYSFvf+aSs8/YF2pqISYO0CiiJCVEOGCxHbQPwBJg+euYbkX4FYeRivMv8FReviQhZ6f6R48eA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6204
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 8:25 PM JST, Eliot Courtney wrote:
<...>
>> +impl GspInitRequest {
>> +    /// Host OS type value identifying Unix/Linux systems.
>> +    const HOST_OS_TYPE_UNIX: u32 =3D 1;
>> +
>> +    /// Creates the request for `dev`.
>> +    ///
>> +    /// The registry keys are [`REGISTRY_ENTRIES`].
>> +    ///
>> +    /// # Errors
>> +    ///
>> +    /// - `ENOMEM` if the registry list cannot be allocated.
>> +    /// - `EINVAL` if a PCI BAR resource cannot be queried.
>> +    pub(crate) fn new(
>> +        dev: &pci::Device<device::Bound>,
>> +        chipset: Chipset,
>> +        sys_timer_offset_ns: u64,
>> +    ) -> Result<Self> {
>> +        let mut regkeys =3D KVVec::new();
>> +        for entry in REGISTRY_ENTRIES {
>> +            regkeys.push(entry, GFP_KERNEL)?;
>> +        }
>> +
>> +        let (pci_mirror_base, pci_mirror_size) =3D chipset
>> +            .pci_config_mirror_range()
>> +            .map_or((0, 0), |range| (range.start, range.end - range.sta=
rt));
>> +
>> +        Ok(Self {
>> +            pci_device_id: PciId::device_id(dev).into(),
>> +            pci_sub_device_id: PciId::sub_device_id(dev).into(),
>> +            pci_revision_id: u32::from(dev.revision_id()).into(),
>> +            pci_config_mirror_base: pci_mirror_base.into(),
>> +            pci_config_mirror_size: pci_mirror_size.into(),
>> +            host_arch: HostArch::host().into(),
>> +            host_os_type: Self::HOST_OS_TYPE_UNIX.into(),
>> +            host_page_size: cv!(page::PAGE_SIZE =3D> u32).into(),
>> +            gpu_phys_addr: dev.resource_start(0)?.into(),
>> +            gpu_phys_fb_addr: dev.resource_start(1)?.into(),
>> +            gpu_phys_inst_addr: dev.resource_start(3)?.into(),
>
> This is using fixed indices for the BARs, but sometimes they're 64 bit
> and take up two slots (see driver::bar1_resource_index). Let me send a
> patch extending that helper so we can use it for bar2 as well, so you
> can use it for both what's currently 1 and 3 here.

If doable, a BAR iterator at the PCI level that checks the width of
the BAR (and them maybe letting the caller filter valid entries
themselves) sounds like the correct design for this.

>
>> +            bus_device_func: u64::from(DomainBusDevice::new(dev)).into(=
),
>> +            // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems =
wrong because
>> +            // TASK_SIZE is per-task. That's probably a design issue in=
 GSP-RM though.
>> +            max_user_va: ((1u64 << 47) - 4096).into(),
>
> Agree using TASK_SIZE sounds busted, otoh this value is x64 specific
> IIUC and even 4/5 level paging specific. What about using TASK_SIZE_MAX
> on x64 and TASK_SIZE_64 otherwise? There is no rust helper for this atm,
> let me send a patch.

Sounds good; let me change that comment into a TODO for now.

>
>> +            sys_timer_offset_ns: sys_timer_offset_ns.into(),
>> +            regkeys,
>> +            vf_info: None,
>> +        })
>> +    }
>> +}
>> +
>>  // Decode:
>> =20
>>  // Should decode with UnknownKeyPolicy::Ignore.
>>  nvkv_decode! {
>>      /// Schema for the `GSP_INIT` response.
>> -    // TODO: expect() doesn't work here before rustc 1.97.0
>> -    // https://github.com/rust-lang/rust/pull/154377
>> -    #[allow(dead_code)]
>> -    struct GspInitResponseSchema =3D> GspInitResponse {
>> +    pub(crate) struct GspInitResponseSchema =3D> GspInitResponse {
>>          gpu_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN=
 }, 0x2000>,
>>          gpu_short_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NA=
ME_LEN }, 0x2001>,
>>          gpu_gid: TruncatingArray<u8, { GspStaticInfo::GID_LEN }, 0x2002=
>,
>> @@ -427,10 +545,7 @@ struct GspInitResponseSchema =3D> GspInitResponse {
>>  }
>> =20
>>  /// Payload of the `GSP_INIT` response.
>> -// TODO: expect() doesn't work here before rustc 1.97.0
>> -// https://github.com/rust-lang/rust/pull/154377
>> -#[allow(dead_code)]
>> -struct GspInitResponse {
>> +pub(crate) struct GspInitResponse {
>>      gpu_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
>>      gpu_short_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
>>      gpu_gid: ArrayVec<u8, { GspStaticInfo::GID_LEN }>,
>> @@ -439,6 +554,72 @@ struct GspInitResponse {
>>      vmmu_segment_size: u64,
>>  }
>> =20
>> +/// Copies `src` to the start of a zero-initialized array.
>> +fn zero_padded_array<const N: usize>(src: &ArrayVec<u8, N>) -> [u8; N] =
{
>> +    let mut dst =3D [0u8; N];
>> +    // PANIC: `src.len()` never exceeds `N` per the invariant of `Array=
Vec`.
>> +    dst[..src.len()].copy_from_slice(src);
>> +    dst
>> +}
>> +
>> +impl GspInitResponse {
>> +    /// Tag of a general-purpose region. Any other tag marks a region t=
hat GSP-RM reserves for the
>> +    /// use that the tag names.
>> +    const FB_REGION_TAG_NONE: u32 =3D 0;
>> +
>> +    /// Returns the GPU name, zero-padded to [`GspStaticInfo::MAX_GPU_N=
AME_LEN`] bytes.
>> +    pub(crate) fn gpu_name(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_L=
EN] {
>> +        zero_padded_array(&self.gpu_name)
>
> nit: it's (theoretically) possible for this to be sent as longer than
> MAX_GPU_NAME_LEN (with the null byte). OpenRM's behaviour is to write
> the 63 indexed byte as 0 to ensure it's always null terminated.

I'll make sure to zero-terminate the returned value for now.

> Ideally we can also return ArrayVec here instead of the static array.
> But that's a bit awkward to do with r570 code still around. Let me send
> a follow-up for this.
>
> I think the only thing that can't be addressed as a follow-up is the bar
> index stuff. Let me send a pre-req patch and if you use that,

Even that should be safe for the time being, as all the GPUs we support
have the same BAR layout AFAICT. Let me know if you think this can be
addressed at the PCI layer in a way that is usable by other drivers; if
not, then I guess we can go with your patch, either as a follow-up or a
prerequisite if you think that's necessary.
