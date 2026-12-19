Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254D2606A334
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IxG1j60V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D93110E279;
	Sat, 19 Dec 2026 03:55:26 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011045.outbound.protection.outlook.com [52.101.62.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7401B10E279
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:55:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G0/1fwzwk3YcxS2EaMKLRoquToFu9KnrOo4nkl2uKi3nldMrZmWZyAuO+Se7NJSWU6uKT93L5w9NEvT++R6j1F2FmqI0q+J1DMlr5Bhj9tvsmWZp+IhCBSbFqJzRtJzDM9bbBEJbxJ8BeTtC8kIfWT8h2P8jL/UroErdtMp2cj0pELA5fcarzVZNqILUlBiGx7yAbYFn9Z0GGyPIgFEUE75Mc8mGiOPA6fVzTZnU7qUmsJ5/CupaGUYsOv7jZS0tQB6YlPJhNt7trnBtvF9BPL4afc1j1+C+fsDWQ8rTGbqGPKOquNSJEAVKVst0QnbTQ5zFN5b3NegEyHPRL5hNZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u8kwLq1yXWbeMi5mEoXqMihA7EkZY6qYnFJwyQ2F5BE=;
 b=JRyNre79L8eAxOSCds9+2fycL3UWWxcSC2rla91+R0Y6JuwFT3gsZb9d6kBDFTIlRCcvKQPqsDOmb83VpRRku3lX/4EdujY59k/fU+fzA4a0kRhJbMTQftAUFNlxxpcBDpL4YSOho8ADFhjfgvEzb6pb/F0j9nj/YIpdl+3FIGeCk0wJn5sV9IrqZSsha+JimVdSZpy0V/igCWgh2Xl6PiIXugEE8ePOMCGEqrL5x78L+mQ5kaJl2NMp1PSLCSD/GXFBQ4PRmXPv1VaYl0yynonbkI2tMfT/zZaDOTqJQv8pn2M6xo0Jc9xdRpcLX4rNB72C0qXrOozW8WBpsGoLoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u8kwLq1yXWbeMi5mEoXqMihA7EkZY6qYnFJwyQ2F5BE=;
 b=IxG1j60VeQSb/92qajlYInWEOHU1eqm95qbbmnofbOZ5cQFqkPCTw65GCpuChpGRY2R6Qr7xTOIbJTuGadgpmmrtATpSlRjz3XAOsDz4yKFIHzGWdnmh+Co9P3SB2uitgQDIGkYyX8B0VvM0iP8RsGDPaW9pFuiypLks0IQ1Bz1hWysNnCpCIQgTdmN3X/zmF7Rs2nCk2GwD3DHQfPZ+VlGQWoPIuEK+ry72RyHT9w8iOeGA9QdI2vZuX50dvCkTpPiTn0IuWiGQKgmS8YdV6QzPBN/tPLSuwUjL1LuoAyZ4NnqLP5NvPUD7HRWvbPYCHxZXbtPlTREzfGol6TK5Kw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by DSVPR12MB502102.namprd12.prod.outlook.com (2603:10b6:8:3eb::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 19 Dec
 2026 03:55:16 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Sat, 19 Dec 2026
 03:55:16 +0000
Message-ID: <f2f45d07-5d37-495e-adf8-6bab73ae0919@nvidia.com>
Date: Fri, 18 Dec 2026 19:55:15 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 7/8] gpu: nova-core: gsp: cmdq: consume elements of
 unknown NVDM type
To: Alexandre Courbot <acourbot@nvidia.com>,
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
 <20261218-r000-followups-v2-7-208594460e07@nvidia.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-7-208594460e07@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR16CA0030.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::45) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|DSVPR12MB502102:EE_
X-MS-Office365-Filtering-Correlation-Id: d90f186c-a573-44ad-1315-08df5d83e482
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|366016|376014|1800799024|4143699003|11063799006|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261022075727099003|261026140227099003|22082099003|18002099003|261028144727099003|56012099006|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1CCq7kiuMFDm8olPc7QDrkcQYPCrHMT8e4TxrGU6JYEt3ga95Hp1CBBATU+H8ZsOLXJtPTQ2oxigkWjOJVx7QG0xsrOJa6/LDgreWKzmDHaENZj/ySuwPuQIVUOWZ5BR9EmzHgAk+FQ0bX+PXalQFlykfhlAVn4h0b9x2qI3+XXdS9cSnwTyG98jS6K2MGM+WZaipdaqaKwc4R/8dH10IBbA1279z+evlsmeNApsHBiA+XdKqIdIHv3WAEuu3pHdo4FDPkY6gz2dwHCIDBblJAj2Do9okiKWv4INob66BgUk5veUvIk1eAIrjbNfTB0YmHRsAPnDSDrIl/ydcTX/oqZc/XuQeP/UnKyzSfgyvAbfOHjzlqChhSvNcS9db2P/T9J57dA7wMoSaT69iUseJ9Risfypbs+Ruax55hyA6TADIIAUgBZW/cnpdSt00kRzD3AfDiHAKdZttYvIPKW63uWUDr7JEb3DV9cFcXldHcTq5fdykrH4Z26Gzdz9X+XfzJlnRjwXeiCVPWel70s/omDG+TLiwI+zO/37TnwGKwQ8GDYLI0jTIrP369b9bBCQ0ctNtDDM+GdjUmPYGlrdm2S1ZD9rYNltrC/NtVPJkYg5I9GOszAzof1Xy+KUSnJiwgSJkrVTE3KzPNmDR+OnFtVXi8zlai/QVeBRrgRfvLI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026140227099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WkpReWpsWVlFMHZHekVURUNGTWxRY2hzZnRkcnQyU3oyeWFPbHZDbHdWdGZX?=
 =?utf-8?B?bVBpdEtEM2xMOENkQzIzRjZaK1ZPd0l6eFRteDFNY2FkOW9hQ00vbjR3b2dK?=
 =?utf-8?B?WVgxeU1VanQ3UkN6TjdZQlpEaCtKRUpnYTBOc2NGdlZLMlR3RzBCdEFsbkN2?=
 =?utf-8?B?M3VHMjJBN3dPbnlya0RKOVUzQmZWYjJlNGF5UXlNYjRHWldZbHB0Q2tzMWxN?=
 =?utf-8?B?RnBYTWg0OWFHVDE2UUVvS0lRWUExWXpKS004YVJjWGtYandMak9ycHdnQmlO?=
 =?utf-8?B?VjdjelN2NGtjM0R3TWtDV2g1R0w3VkFxWVJQaHZsMFdodGgyY2dQRmY5eU9p?=
 =?utf-8?B?MlFJKzF0dDdWS3VOT3RPazRDZHY1QTllemdZczFlWmVWVHltejR6L0Vsb2pp?=
 =?utf-8?B?K0E3dkRxNU5pNmx6K2hid0tKY0JvWHAwcE9wb0k2ZHlXS2szQmJpV0EzQVhF?=
 =?utf-8?B?NnhHMFFxRC9rdXVBa0E5Qm1NQ251NElKdHRXOW00MG9PVjI2Ri9lTE0zbTNV?=
 =?utf-8?B?c1BBTmFMTUtlcjlwUmFZR1RMbHlveWNFZHFMTExyVnk1SkhnMHREa3RtbDBq?=
 =?utf-8?B?NnBBZ0xZMU1LWG5FRmVtZnZnQndodkVlYXpVOUM1c2o5aEYwYjROQjVNblVt?=
 =?utf-8?B?YURzVTlzc3RMdnNKcVU4cDRJNTBZMytzTkM5M05iK3RJeFM5R1ZXZm1DR095?=
 =?utf-8?B?YzYwRUl1d0JUR1VPTEQ0d2ZGdDduZXFTMW1pSEZ1L1lrZGFTMXFNdzBqSG1t?=
 =?utf-8?B?QUtHK3N4ZW9CZ3hUbzJHeThYN0tEZHQ4eWwvOUV2MTlQbjdDbUpZSmZLMFhu?=
 =?utf-8?B?dTFCRmZZdzFzejkvN2N2Ymk4d0JjeEhvSzdXQ0tyMHQzWWdOYk9zOTMxK1pN?=
 =?utf-8?B?OWpQOHpudm9vN1ZnaHVybFlKS1Jac1ZVcnoxVUtnNGJ0cVFkbXFpb0VCNlpt?=
 =?utf-8?B?cXo5dHJHSkJ4cG0zVll1RFY4cnZ0VkQzc2F2Qlh4TnFFbWhGWk8wQ0ZRNDU1?=
 =?utf-8?B?aGFjK1EyTS9rdW9yQmRvd0JuT29IMjQ5VTRDVlZ1Y0N0OEtmQTZpNStDSlRF?=
 =?utf-8?B?Vml0WEdyU2xzeG1OMGhBVjVVeUNaOG8zcEoxSng4TlB4bTNxTVBnZVdkdHRJ?=
 =?utf-8?B?c0lqWUEyQWdjTWJldDZITDduaDVsWE9EeG5zY2JPbWlQYm11Y00xMUNONzhi?=
 =?utf-8?B?K0xmR0lhWTBjSSs5Tm56UXZWaEVtRnBOeU9XeU1mMHY3dTVUaSs4SWVCTWRL?=
 =?utf-8?B?Y1A4OFZWY0hibXI5aVhTejZHSnZKZmhiMTkxY09CTGVZdHpab1dEaCtBQWlW?=
 =?utf-8?B?MWI5SXVNTlltL0RBMzJrbS9BVXBvL3JqVkJIUjNXMyt5WmpRNSsvUnI3eG1N?=
 =?utf-8?B?R3ZXNWx2Z29ZUmpNZDFIZ2tPd1R0ZER1UGIwNUdLM2NOMDVzbDg4R3Z4VERw?=
 =?utf-8?B?ZjEwb0pXQTBCbEhuNU0rUmd6VUVrd2NMVWwrQlJKOEJob0tjNlMwOGR3Y2xi?=
 =?utf-8?B?dlNnS05sSTIvR1Jyd3FwdkZ4aU12RUZyOXZIRSs5RGZSSFI3WTkxQ3ZHNDh6?=
 =?utf-8?B?TlZJRjVIOE0xcmtPVTdXM3Rad1hHTTlPaUFtd2Z6OUJ4NjBTdWkwWU10TG5B?=
 =?utf-8?B?SnVPZW5idm96QlRvVE44TnBOdXFmdFpkWldxYmVlZkR6VDlBaFNhMm5kN2JQ?=
 =?utf-8?B?bjNHRW1iWFZrbmJNekhnb2twQmVwQXRad04ySG5VdUR0dXB5VDlVRTdHVGdM?=
 =?utf-8?B?c0pCOTFFbUFnbUthb3RkNmVXdnYwb1pOY3lHSmNCdzM3cFlNYW84YjdjdVVN?=
 =?utf-8?B?K2Fjd2ZkNitkS3ZJcEwxTVhvS2QrYWtzbk5WaHhoeWFKQzNyVHpNUnh3aWVq?=
 =?utf-8?B?VUVJTzc1WS90QUNhdk43dDN1SXNiUHI2QmY5VDBmNWtWMzQ4WHpPSzltUkJp?=
 =?utf-8?B?bi9abTJlc3R5ZXczU3ZEdEJYNTRidG85YVQ4bHlmeUFJa1kyM3RwVlVFQmdn?=
 =?utf-8?B?dWRaTUx1aFlHSEJ2WURLNzN0SW43eDNTa2tSMXE4dC9VZzFNU2VlVW5DTjc4?=
 =?utf-8?B?ZUFpM3JhNklGK2xmVGdEQmZrN1hqWFMwQUhxdXR1NlRRT1FVRnFkSnVSaEkw?=
 =?utf-8?B?bEc5bkJpckYzd3BSRHNlbmdpdC9YQ0ZEemV6QTg0eGRsV2xPZWV2aEd5ekhj?=
 =?utf-8?B?Z0JqS3d3UnRKVzh2UnZvNmVLeHZpbDBSVHk3aXJIN2ZMZ2NhMXZKMHhSNWVr?=
 =?utf-8?B?TkQrYTZJZUFXZGMySFJTZFhJTmhiQWpHKys0cEZlMXNvNWlEd3F1ak5oVWJE?=
 =?utf-8?B?cnR1ZlBOSThrS2RJY2dqS3RiSW5wckhhTjdhaURJYXpLRVlDOUttZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d90f186c-a573-44ad-1315-08df5d83e482
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 03:55:16.7264 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JRawraomm2hBJPQxF9EEBajB7zSTWDR16IgyU0K1Y/G9YBUVI5TnVrLoeVLPYBTKcu6mi4qKBKffgDQ9FS4JEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB502102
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 4:37 AM, Alexandre Courbot wrote:
> An element whose framing is valid but whose NVDM type is neither RPC nor
> GMC currently fails the receive with EIO and stays at the head of the
> queue, which stalls it for good.
> 
> Its length is known, so log it and move past it instead. OpenRM also
> moves past such elements, although silently.

Nova should also do so silently, I think. (Probably I'm the one who
added the noise, so apologies for the churn.) Below:

> 
> Fixes: f22436b834a7 ("gpu: nova-core: switch to the r000 GSP firmware")
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
> ---
>  Documentation/gpu/nova/core/interrupts.rst |  6 +++---
>  drivers/gpu/nova-core/gsp/cmdq.rs          | 26 ++++++++++++++------------
>  drivers/gpu/nova-core/gsp/fw.rs            |  7 +++----
>  3 files changed, 20 insertions(+), 19 deletions(-)
> 
> diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/gpu/nova/core/interrupts.rst
> index eb7aa8da8733..a6fb68b476a5 100644
> --- a/Documentation/gpu/nova/core/interrupts.rst
> +++ b/Documentation/gpu/nova/core/interrupts.rst
> @@ -582,14 +582,14 @@ reply or an unsolicited event:
>  GMC replies match on command ID and sequence number, and GMC events arriving
>  during a wait go to the caller's handler; unclaimed replies are logged at
>  warning level and unknown command IDs at debug level, and other GMC events are
> +dropped. Elements of unsupported NVDM types are also logged at debug level and
>  dropped.
>  
>  RPC replies match on function code and sequence number, whereas unsolicited
>  events match on function code alone.
>  
> -The read pointer advances past every valid element, whether it matched or was
> -an event. An element that fails framing or message-header validation, or
> -carries an unsupported NVDM type, stays at the queue head and every later
> +The read pointer advances past every element that passes framing and
> +message-header validation; otherwise it stays at the queue head and every later
>  receive fails with ``EIO`` until the device is reset.
>  
>  The polling path and the IRQ thread both read the queue under the command-queue
> diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
> index 83c842f00d51..e730353a06b7 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq.rs
> @@ -57,7 +57,10 @@
>          GSP_PAGE_SHIFT,
>          GSP_PAGE_SIZE, //
>      },
> -    mctp::NvdmType,
> +    mctp::{
> +        NvdmHeader,
> +        NvdmType, //
> +    },
>  };
>  
>  use super::regs;
> @@ -441,6 +444,8 @@ enum GspParsedMessage<'a> {
>      Rpc(rpc::RpcMessage<'a>),
>      /// A [GMC message](gmc::GmcMessage).
>      Gmc(gmc::GmcMessage<'a>),
> +    /// A message of a type that the queue does not use.
> +    Other(NvdmHeader),
>  }
>  
>  impl GspParsedMessage<'_> {
> @@ -449,6 +454,9 @@ fn log(&self, dev: &device::Device) {
>          match self {
>              GspParsedMessage::Rpc(rpc) => rpc.log(dev),
>              GspParsedMessage::Gmc(gmc) => gmc.log(dev),
> +            GspParsedMessage::Other(nvdm_header) => {
> +                dev_dbg!(dev, "GSP receive: ignoring {:?}\n", nvdm_header);

Let's not log this. Open RM is surviving just fine without it, and
Nova can, too.

With the logging removed,

Reviewed-by: John Hubbard <jhubbard@nvidia.com>


thanks,
-- 
John Hubbard

> +            }
>          }
>      }
>  }
> @@ -668,8 +676,8 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<GspMessage<'_>> {
>      /// # Errors
>      ///
>      /// - `ETIMEDOUT` if `timeout` has elapsed before any message becomes available.
> -    /// - `EIO` if a message fails framing validation or has an unsupported NVDM type. In this
> -    ///   case, the read pointer does not advance and the queue is stalled. This is a fatal error.
> +    /// - `EIO` if a message fails framing validation. In this case, the read pointer does not
> +    ///   advance and the queue is stalled. This is a fatal error.
>      ///
>      /// If an error is returned, then `f` has not been called.
>      ///
> @@ -684,21 +692,15 @@ fn consume_element<R>(
>          let elem_count = message.header.element_count();
>  
>          // Parse the message header according to the NVDM type.
> -        let message = match message.header.nvdm_type() {
> +        let nvdm_header = message.header.nvdm_header();
> +        let message = match nvdm_header.nvdm_type() {
>              Ok(NvdmType::RmRpc) => {
>                  GspParsedMessage::Rpc(rpc::RpcMessage::parse(self.dev, message)?)
>              }
>              Ok(NvdmType::GmcApi) => {
>                  GspParsedMessage::Gmc(gmc::GmcMessage::parse(self.dev, message)?)
>              }
> -            nvdm_type => {
> -                dev_err!(
> -                    &self.dev,
> -                    "GSP receive: unexpected NVDM type {:?}\n",
> -                    nvdm_type
> -                );
> -                return Err(EIO);
> -            }
> +            _ => GspParsedMessage::Other(nvdm_header),
>          };
>  
>          let res = f(message);
> diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
> index 2d8b99695b6e..d712d86092d3 100644
> --- a/drivers/gpu/nova-core/gsp/fw.rs
> +++ b/drivers/gpu/nova-core/gsp/fw.rs
> @@ -618,10 +618,9 @@ pub(crate) fn element_count(&self) -> u32 {
>          self.mctp_payload_size.div_ceil(cv!(GSP_PAGE_SIZE))
>      }
>  
> -    /// Returns the NVDM type of the message following this header, or `EINVAL` if it is not a
> -    /// known one.
> -    pub(crate) fn nvdm_type(&self) -> Result<NvdmType> {
> -        self.nvdm_header.nvdm_type()
> +    /// Returns the NVDM header of the message following this header.
> +    pub(crate) fn nvdm_header(&self) -> NvdmHeader {
> +        self.nvdm_header
>      }
>  
>      /// Validates the framing of the element.
> 



