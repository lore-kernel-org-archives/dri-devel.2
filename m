Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12ED0606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=mLdzwu+v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B9E010E6C2;
	Thu,  3 Dec 2026 12:31:56 +0000 (UTC)
Received: from LO3P265CU004.outbound.protection.outlook.com
 (mail-uksouthazon11020133.outbound.protection.outlook.com [52.101.196.133])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E4D710E6C2;
 Thu,  3 Dec 2026 12:31:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PftyHgol62qWfZgxL+Ob5xBbzoHgqpy7dYzRdx+fN3+QesoYbQNUP3oTbebx+FlP9ULBDBQjsyf/WhpoGZn4hHQ3aWmHk5GQ5i8rMFNFUBcCvP7s6+KN3FmDkut6b82YmMbAR/gk96miSQu+GsfsQNZaEpKY4rVa2sykZMC8mR/8LlhJewU4lAqcTBbfArXFkNyXcLpGYh8wOy9x+KFDZjgWgcVSKi00pe8dEhoQyeMrAzmqFv2CURuw5MATwug5lutnuHRxGqkA5kUAGthIN3r83VFen+HZYvPQJnzMuIhnv3Na/oUSM1mj+U2eDLPMSnkQ1B7QLprc8FOw7VUlgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zk50EqcY5miK7umGTFkGue4cZD8DO1Hg7Iju5FMbMlU=;
 b=q+/YAwfFgvc4EG0JuK6RevCQ8b1HrsoBuuD+MQ0ZwS6W07Nkd0MiTaVDDQwqeRl0k7/GA4L36o9kOCepFThK/6JFqcq97d9ZVvCWR29YpLLwpp9Xy8EVduyhoSIT6rchgwhPrlmuozGlgUgQIIeP4gaGpvMaonWXshJJynx1fkr7JIFV/Ts+jQ8gv98hFjEp9hKtd6aZY64XzTOReWHe26mmocaLwUyciL9nPMxks6HpOuFvc6FAjWNL85KqKUaFIa+2E/JwWtAHoUfAxRheZraFgjrAD77GKN1JKDnDP7r7LbUs4dZs7b83dH2GQ2ay/evNlrQFT9NPa4gn/55mzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zk50EqcY5miK7umGTFkGue4cZD8DO1Hg7Iju5FMbMlU=;
 b=mLdzwu+vs3Q18jCDRl/H81FseSnATXyUm6kWFVUCNm0x7kQkVrQIOELZ9eYnPSIaHlI4AOXz1i2y0WCypPppF7oSeOn7ZfHS7g+ZRPEnxAgElZAQ9WAAwNdZMG8tU2lFciH03ZcLjANYXA7PvWFZmCu5QIbwzBaWo6KkJdeRHS8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LOAP265MB7976.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:474::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 12:31:44 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 12:31:44 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 12:31:43 +0000
Message-Id: <DNB3LISLMKHJ.1ZTBLQHMGS28O@garyguo.net>
Subject: Re: [PATCH v3 2/2] nova-core: only bind to GPUs when explicitly
 requested
From: "Gary Guo" <gary@garyguo.net>
To: "Dave Airlie" <airlied@gmail.com>, "Gary Guo" <gary@garyguo.net>
Cc: <airlied@redhat.com>, "Lyude Paul" <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 <dri-devel@lists.freedesktop.org>, <nouveau@lists.freedesktop.org>,
 <nova-gpu@lists.linux.dev>
X-Mailer: aerc 0.22.0
References: <20261124-nova-nouveau-gsp-v3-0-e1440479ded6@redhat.com>
 <20261124-nova-nouveau-gsp-v3-2-e1440479ded6@redhat.com>
 <DN3IDZ94G4NN.1FUTSE7B4G1ZK@garyguo.net>
 <CAPM=9ty4D=Puo4C5-B9fDtGNSu52h-ZUQgaiNBcw0LeXxfh6Dg@mail.gmail.com>
In-Reply-To: <CAPM=9ty4D=Puo4C5-B9fDtGNSu52h-ZUQgaiNBcw0LeXxfh6Dg@mail.gmail.com>
X-ClientProxiedBy: LN2PEPF0002026C.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::549) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LOAP265MB7976:EE_
X-MS-Office365-Filtering-Correlation-Id: 2874c7fd-1770-4c24-ae56-08df513963cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|23010399003|366016|1800799024|4143699003|5023799004|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261022075727099003|261022113327099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: bdDO0wVfWL9cMXOtJFV/U8m2fcHvOLz7sIwBepFKQoq/kg8W0H033yUlecWBbr/7MXfRoyP8hhrg9nujlNChKLKRix8egzCHmef1vCa55bxNzsYhRKQI91yVJv+pAxxruHp7pA8sJfrfQXnv1NDhaZnsH2Yt9dmkyMilAF0Zwsk1l5LTZDLD+rIl21VITLQUzlBH5YTIFdxOemkYmrTAJo7GPOIoxeMpOfeMXE7nRx9HO3DKIc+WxE2bHxIHbOyrpPQUl/lHZqJviM5l6lJ9cJ+d6uyeIsD8Ln+BOnYNgCqO0vdLfoTgEWv9fbGPD1mCGsR7CpfVP+nTv85xkyNjnuPtZ+7eGvnJJ6PNv8JEmnrMKUYMbruwuzgiwW89b8+v93wcpYmxm4R8kydN0cLCPqKbROtobdFHq2AjWQz0csTS5hTiWDTGIr9QvhWy2n6O+3OwtVqX7jnlDjK7ZKhhu/ndcXHEujlI+B63O2op94Ke2ZLpn7SMh6ME9tk9wBHuPx8JMXAjlVlC9uQugPbPs79ceyDa1bOc8bWVXFlAgxqOqw+iXu10JTbK7QvG8nZCR/iSXA6ka+JBMDfv/9DYJUOiFx6wvlUTG1HUMmO9F1LtwefK9y5kY8zGt2P6MiPmZcMTUW84GyMNw9sPNok9wvV93iCHGBfvQ9vHn9mbjEY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(23010399003)(366016)(1800799024)(4143699003)(5023799004)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022113327099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2xiV1doNCt2bWxtajRjQmEzMm5SdEhIOTdCTmp6UnB1Qm9qVHRjL0hvcWxl?=
 =?utf-8?B?NkRDMGwyYjBaT0Z1R29CbTBQODF4dVNmWWowZjFidis2TnJvcGcwajJpQXlo?=
 =?utf-8?B?cDh2MVhSM1dlMzcvRm80QUMyM0J5bGg0WjV4bnRBcHVCZGpHRE1Hd3NhNTdM?=
 =?utf-8?B?bkhUdzdUZWtLbGRZMWVrS0NBQWFNN2Z2VE5BZmJ4Um8xN055d3JCalhUK25h?=
 =?utf-8?B?UldnemhEb2VTM1NkL0NRN0ZnVXZ0SloveGttL1BSZHVSWmlnekRJTXNXUmJt?=
 =?utf-8?B?cjJMeE51SGJkczBuRU1zWW1JT0NRMjlBZXAvckxJVS9GMTkyY05naXdtRXBT?=
 =?utf-8?B?YjFmUXFaM3hSVzBmaCtudFdmS2o4dHMrSllnSGNESEozSzl5UmRnaWQ3Z29t?=
 =?utf-8?B?Z0FXa2lWQ1BFR0tQbG5CZHhrdnBCS0pMMHcremwrMzlhZllpWDFsTVpIS0xP?=
 =?utf-8?B?YlhHQ0tObzZHT21NRE5uRTQ5NHV4NlQxdS9Xa1FnUW1HVEhjeGtSS2hINGpH?=
 =?utf-8?B?UUpaYlJzbFpGU24zMkhFOE5mVDZNMUVJWWtrRFlXMllFemIwL05XUWY0MU9k?=
 =?utf-8?B?UVZmZEhvRjFEb0QwcHZKT01VWjQrSEVTblJGbU1RcVhCKzZDNGJpSk9iUTNO?=
 =?utf-8?B?cnY0YXQzSEQwT2JqcmNsRGhNb3Zaem51SmVVaDMyVHZVWkhBUUI4eFRja3ZY?=
 =?utf-8?B?OHlDcDRDdGg5SEFwLzN6V3RJNHVHZE9vVTNPNVZWdUxUalVzdkRqQnBtanI3?=
 =?utf-8?B?ZHB1dXZpaGNnaCswYjVHaWw5Q1RwNysra0xuMnJnQ0lUNG9yRlIzQ1d5aEtN?=
 =?utf-8?B?bXhtTkhKZzJMY3BFaTlLOElZU3U1b0IyREFabnhyYzQ4eVNMVVVGQ2JTQkZo?=
 =?utf-8?B?cmZJYldxbERNK2Ruc0hXZjc1cmM5djBoYUdPazFXY3FxS0ovbWlPbEYyTDl1?=
 =?utf-8?B?aEhxaTVOeVBaMEdqN3FjdVQ1QjdyTGJTOWxHdmEzZUMyVnl4aG1OMEEzRWNO?=
 =?utf-8?B?NTZNQm1md3pRMWZabmY3bW1UbzNwMXplN1JYVTFrU0FJZ3orWHhpQUZrc1d0?=
 =?utf-8?B?Yit6NGJFaGlYS2RQVEE0MTA1Mm92emxuWVI3c2o5T2hET3JCMFpnYTc1YXM4?=
 =?utf-8?B?RnlUZHc2M1NTRnRLbzhIL0U0QlpJZDFiSE1ucGI2cHVvV0k0bEQ0UlRGVWM2?=
 =?utf-8?B?UlRyNW1oTVdNRTBBbHo5WG4wSEdrK0xmaEMrR3gzejlvNWdwRjNwRHdtWklL?=
 =?utf-8?B?MjMzbTdMSjZKWmkxYjNxS3ZIL3ljcCtsdmhuSmFQRGNXeDNjYTVuWkNhSnRm?=
 =?utf-8?B?Wk9lVlFLL2o3cnNQUUd1Uk15VnlPcFgzaVN0NTA1R3pTN09YZmpuM1ZUU04y?=
 =?utf-8?B?bnlvZE1CRCttZ0luLzZ4WUloS05vR3RIbDBUenJWbmt0dlBHWGVjem51Q0I2?=
 =?utf-8?B?UGRhMUgyQkJNVnVNNHRSbWU0eG5IZ09Rd2ZzLzFaOHRTWS9iVytLaXQ2NzVt?=
 =?utf-8?B?S2RlVXJkR29rRi9rZ1NEVnBlVStscmQ0VUZacG5xRnNSeFN1SkNLWEswbHdR?=
 =?utf-8?B?OGNXbHRLdCtLaFBhanYrbnBNN2IrQ09KY2laVkxaNWdrT1FMM1FUTVNpSGlU?=
 =?utf-8?B?U0RkYVJVTitaNnRaM2ZSZGpHcWNVTU5aS25la3h1R01LSFF5NHlFcHFwNGtu?=
 =?utf-8?B?VVBTVXRBaWpVdkN5S2Y0WDlLbGh3ZGY0cE5xUXh1QlJTdXlJREdjazhlNzIx?=
 =?utf-8?B?UTNEdmR3ekpsaEhoSWhTSjJEWTBGKzA5VERRb2RHdDhxR2V3azliMStRQXov?=
 =?utf-8?B?U0t5blFEUFVISTRtMjVPb3FKOTJzTkhKODZoTlQyQk8yNXNKQXBJSCtSNXFQ?=
 =?utf-8?B?WmgxNlJJdGVicjVQZzh5QXRtaDhVdWVmNXRGQWwzUVBicGpuUmdVNkp4S3h3?=
 =?utf-8?B?UlVhUTN5YXN3Nlpua1hxd2NsUVpNaHc5VDRybFByVTRZRDZWUWQxMEZ3SHho?=
 =?utf-8?B?bmg4VVJpblpyUmorOTJ2bzRINjM3VmFET1VyMGd4cC81Y3EyOUdBOU1pZVZB?=
 =?utf-8?B?QjFYbVpvU1RNWFNWbU9UMkY0MDNtSUlNYkgycTNoQitaNGxTb2o3VFJkRkxn?=
 =?utf-8?B?cGJOSVU0ZU5YWlJKUEI0YXZpQk5mZ3dKNU04WGw0YlpqWEl4MVdFV3VzUkhu?=
 =?utf-8?B?bm9RcUczVUNtdlRIR1JJRXhCcjNyZm5oaGtzTFFtUkU0ZEZydUpaUmM4Uk01?=
 =?utf-8?B?SUwyT1lkV2wwTThqM3gvRExpa3kxMDdCb2xOVVZHR1NRTGpFejJxbHo2dDFq?=
 =?utf-8?B?NkhvUVZWUG1jeWpldnZsME1qWjNYVDQ0YWlKUUFaTmo5UTdvRlE0dz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 2874c7fd-1770-4c24-ae56-08df513963cc
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:31:44.0421 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4jmYyHVi1tLvNx8zC8YpgT7ciSgBj4SWWz8tk+IJEYG9Un5Y4uqv0vjbZ/59XyGTyQQ072/Uc+5ir+AY/jpnKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOAP265MB7976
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 3, 2026 at 3:51 AM GMT, Dave Airlie wrote:
> On Wed, 25 Nov 2026 at 00:26, Gary Guo <gary@garyguo.net> wrote:
>>
>> On Tue Nov 24, 2026 at 5:50 AM GMT, Dave Airlie via B4 Relay wrote:
>> > From: Dave Airlie <airlied@redhat.com>
>> >
>> > nova-core currently binds to every NVIDIA GPU it supports
>> > (GSP-capable, Turing and later GPUs), competing with nouveau for the
>> > same devices.
>> >
>> > Add the NOVA_CORE_BIND_GSP Kconfig option (default n) and a bind_gsp
>> > module parameter, defaulting to the Kconfig value and able to override
>> > it in both directions. Unless one of them requests binding, probe()
>> > rejects the GPU with -ENODEV and leaves the device to other drivers,
>> > such as nouveau. The PCI driver still registers, so module autoloading
>> > via modalias keeps working when binding is disabled.
>> >
>> > Signed-off-by: Dave Airlie <airlied@redhat.com>
>> > ---
>> >  drivers/gpu/nova-core/Kconfig      | 21 +++++++++++++++++++++
>> >  drivers/gpu/nova-core/driver.rs    |  4 ++++
>> >  drivers/gpu/nova-core/nova_core.rs | 23 +++++++++++++++++++++++
>> >  3 files changed, 48 insertions(+)
>> >
>> > diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-cor=
e/nova_core.rs
>> > index 84f777844592..483e5c1d427b 100644
>> > --- a/drivers/gpu/nova-core/nova_core.rs
>> > +++ b/drivers/gpu/nova-core/nova_core.rs
>> > @@ -68,6 +68,25 @@ pub(crate) fn debugfs_data<'a>(_dev: &'a device::De=
vice<device::Bound>) -> &'a D
>> >      }
>> >  }
>> >
>> > +impl NovaCoreModule {
>> > +    /// Check whether nova-core is allowed to bind to GPUs.
>> > +    ///
>> > +    /// Binding needs to be requested explicitly, either through the
>> > +    /// NOVA_CORE_BIND_GSP Kconfig option or the `bind_gsp` module pa=
rameter.
>> > +    /// Otherwise, NVIDIA GPUs are left to other drivers, such as nou=
veau.
>> > +    pub(crate) fn check_bind_allowed(pdev: &pci::Device<device::Core<=
'_>>) -> Result {
>> > +        if crate::module_parameters::bind_gsp.value() {
>> > +            return Ok(());
>> > +        }
>>
>> This will reject binding via sysfs, which I think should still be allowe=
d
>> despite CONFIG_NOVA_CORE_BIND_GSP. I wonder if we can support such cases=
 just by
>> setting ID table to override_only if the config option is set?
>>
>> If module parameter is set, then we can pci_add_dynid to add a match wit=
hout
>> override_only being set.
>>
>
> While I think it "should" be allowed, it's not a simple case to just make=
 work,
>
> the current override stuff is vfio only so we'd need to extend the PCI
> override, which I think if this is something we want people can do it
> later, it's over complicating this series, whose main goal is stop
> distros doing stupid things, not enable users to do more stupid
> things.
>

Fair. I mostly think this as a useful thing for testing. Danilo suggested t=
o me
in testing environment it could simply be achieved by rmmod + modprobe agai=
n but
with bind_gsp set, so no objection from me.

Best,
Gary

