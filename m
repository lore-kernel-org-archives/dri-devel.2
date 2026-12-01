Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EE1606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WZ9h4/Zp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 308A210F9E0;
	Tue,  1 Dec 2026 15:14:54 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012039.outbound.protection.outlook.com [52.101.43.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E815910F9CE
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 15:14:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BBf+X3DP02cQ2En9rweBn7jAwTg7y0Hpao2chXFQsEel1IOYPx08OC6TJNizcR9J5OFbwlmc6v7Tv13W7O64qJSuvPmCSxAe+qNY1XYevN692BwhMoaRExox9ss0yfTZ0iBBbA+2KAHFWzr/nxDFqpJ1PKC0xlu4my8sAI1vY06h6Oa3KYe4RYrX702DFt+YEqzx161PQNAxr7K5+nzoiXL1XxYRFjvs+aU35p8Vu06ntvBACufCji7XzxXMNk/PMDA/zlPamjt+F4gZQG5G/rBWgGHKdU+9T0QVVLFrEnCuF1gbJUGLf7z8YNWDFM3Fk9n8L9jwGWRIww5XsXK39A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7sFF/q6u/v4Eem3njUQgws1T10RMf7yd46KOonyY4sc=;
 b=QPyOSIA2Z19jTivP7LoS4vKjbHEp47Nv69MDwX7F7PIPdP4EghiaP6GGFRjaSrFhDwG6W5NGsmqSNlJ20HDe3nGPZbtET9up7BLfNoLxrA3JTg0qE4uffDRs3GGZItoOwuZWD2e+CrfbBST+g4kfuhitsk+vA+nCo/3Qmjv+6HX6x/IeAvCAjPUVrJBI7SeuTJRU6A8st3NsydgWpK1ljZTVnbdqo1vKHSR42FTlcuLn0s59ucBKYlC7HHXQ0S+GQOicK07R2OpCUaDA1VSIkgM35kUOOWHDrXAtPVpAaE6ieK/uBHDqg1ThnvnjD+MQrQviE21r4Y+OE/O6yNIFYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7sFF/q6u/v4Eem3njUQgws1T10RMf7yd46KOonyY4sc=;
 b=WZ9h4/ZpbMbH9+/dukvuhF2v1ofCUys6RWP27z1ehBgk5QJGbGYfHNTInDE17PEFKYOwhclXCwJ4AfdzpeX6qpE8DxSk5i+rORL67W+MEvsxqQHUnp7qZGp24XwH9uqRa0G6Emp2IeRUDLUSCMWtDi0X42pUvcsiQwRlbXB0cBTY1JOxClSjX5VIG2xsMrbnz22f2/tgmnIBsD2GfRY66KnrNexPsJ4tu/fJJJ3+pp13GMD5ovfLBBdA2nkMFjNkkB5dS89m/un9qT2LF31o2fRAwGoZ95tdK+mGdy/ug4xevL8LSKyOnsNq+uU47eP5VNPVicSjGFxEnvAqK4Vs3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH2PR12MB4214.namprd12.prod.outlook.com (2603:10b6:610:aa::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:14:42 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 15:14:42 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 00:14:38 +0900
Message-Id: <DN9HT6B0MZEZ.CMX0TSZ161VO@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 14/14] gpu: nova-core: gsp: add the load-and-execute
 event dispatcher
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
 <20261130-falcon-v1-14-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-14-cb94f87b5674@nvidia.com>
X-ClientProxiedBy: TYCPR01CA0199.jpnprd01.prod.outlook.com
 (2603:1096:405:7a::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH2PR12MB4214:EE_
X-MS-Office365-Filtering-Correlation-Id: 716f4e4f-0c9f-4785-2faf-08df4fbdd30c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|10070799003|23010399003|1800799024|10067099003|56012099006|11063799006|261009221227099003|261021121427099003|261102123227099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|18002099003|22082099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: mBj7jQmZTTaDcerxwnQnZdNwHZ9SqrPx2XYgKd4FRtlqcoef2VPJp6swG4wpHSLoIlzC9tTAzoCm/AVWmv9p6v4U+dpRKhbk8E4TK0CojKHx9uAUbdrYh6GPbsLJt2sKNuXDn69e1bprxGPsCJzKY9PdYEdSfQkEyfoiIxTC9u8T1xO67rVDwrd1lIMUppbMCmJYIiHeq1YJg+Mym4VwDtjSqfRWOi2bKpr4muEvUVdF9otPsabTjaAv6mluUERzFS6I6AAiVNXZiTZxGPg4uWYRmnRd2j46NCqYa39PH+RGEwdX7RF5S+9hz2ixwAn7vUvHSme+eDBnDT/gqUoIZaRPJ/FHFfIddghUUavwPGJNCFssN3CCovcVviCDUkvX+ECQr21o0YGYrGA+e0Tr6g2kog8NX2WCZs++FJMxsj8wsCbv1QLXxEX2y/ruE0WD7lGpw63p+1iJD72NY7iqB4B1uAgiZQ1v52qwRxnvQJsAM62yD7TgwLCKrR0rWV2QLYp3lb1qzoIVesopVc96+hnmKF3c009iHB1ErOd5dIBIScQxmyEtOrtMxaBDmCge78eKGilHFa+u19Q3Cls7f4ed5XXq1Qp5e5D2i4DzZzMVjVIeGvdqI0dQ/jzzOu4kraD0VMK31OoGC04uKo9o6qYISr4d0Cv6U0XKyVtvSfw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(10070799003)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261009221227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UUp3c1IzcWM2aFZ2UGxQRXpxVytESm5FUG9ydnJ5WWp6Y1dOa3dGTm4rWTFn?=
 =?utf-8?B?Rm5IOEIrdldOSHVEcElYV1F2WEFPcEcvQ2I2M2VMY2tEZzNxeDBvWTJpN3c4?=
 =?utf-8?B?ZWVuNHdKYUpXOU1YWG9NVFpWQVd1Um8zOHM1dWVxYjUxU1V6Tmw4aG53RUZw?=
 =?utf-8?B?SVlSQTZaMHlIQ1d5RWpoNFQwRzJDeVZzT3VWb2x2eDdiaDFFYlY2U0hlb1ls?=
 =?utf-8?B?Umo2dkt1VDZZMklYd3R6aGgzTGNTcENtOGxxZnc4RGhwM0lYdWh1U3NIQ1pL?=
 =?utf-8?B?cWpQNjNPdW1jUmY1aU4vZVNaSlB0LzVsUnBWUCt6SElpSjlWVEZ6WFBxRkU4?=
 =?utf-8?B?eHB4UHV6ZVVJdjlUTlFyRjhFaldRdzBCTnpFUmdXS3UvN3MySFVHRWhGY2lS?=
 =?utf-8?B?MGYxNjAxZFpEUGx2QnNteXMwNzRhaWxDREl3aWRkMTFNVXBlTllQTm9xZ2cr?=
 =?utf-8?B?ckpZVHVQdi83Y2k3dzFjbHY3Vk5FdmxjL2dpNXlPNzJXTU85VGg3Rld2U25y?=
 =?utf-8?B?K1F1MGNjbCtjUXRKZ3VuVWF4WTFGSlpzbWlmSXFIa2hSN0Z1a2J6NkJPVkty?=
 =?utf-8?B?cUFUZ2lGRzJPRWRuVERUaG8vQzV2YzRjaERhYWYreHVndGl2RStwcHMvTUtM?=
 =?utf-8?B?d3FESVVCVUxNaEoweFlwbmNRWStKUFJLVkM3ZjRPeXhnbVBhdWRqUnZSdllQ?=
 =?utf-8?B?UUZOcEtySUlCQ3VLNDVHSzVwS3VIa1N5ZnA3L3RmNW9XempFVzZUcDNwUzRY?=
 =?utf-8?B?RFh0TVZuQnhDWUdsUzIzcmxtdFR0bE5CamR4SzJEYUZSSGROS1dpVUlQVTNa?=
 =?utf-8?B?UDVteFhWcklXSlJZaGY3UUVBN2RTTXA4bC9oU0R4ekNlYzZIdCt3OVRKVGNr?=
 =?utf-8?B?akhqNVJhSU1aZGczZWUvNzVaZmkvb013NDlleHU4YWU3R3oyYUhqaVFWbklP?=
 =?utf-8?B?MFQ4VTdPa3ZDMk1BOU0yK2pTMzBNcnVFYnRicFNVNzhuaGQyeW04Z2JnalA3?=
 =?utf-8?B?SGNnUXJhaDE3RVNzbWhQWnVVR1UzQmVadi9WZ3l0QS9Zc1B0bU8zOXVCcTZX?=
 =?utf-8?B?Q0VGWU51RFdjSVRBNldKd3lEeUVFeXRlQ2tMR0FCSWFWNEluTE55dk9uOTR2?=
 =?utf-8?B?YUhtMWM5UHhrMitCZGRwRjAya08vL2Z1a3NNY0oyWUgzRkVDa1paNjFGZ1Uy?=
 =?utf-8?B?TjAvREFkaSs1UXlzbmNRTEUvOGx2Tk9TQlRDZTR1STY3NlU2RHd5UU5tSTJk?=
 =?utf-8?B?Z3R6SEZHem1HUElQSSttRU9mSjVDSmJFbElPb0IvWEdRUmsrbjJEb2FuZkto?=
 =?utf-8?B?L01YVVRrT3RKd2FtTGt1dEVLVzBKM05UQ3hTbEF6MkpaZHlVUXdrZTNub0FR?=
 =?utf-8?B?VmpEeFE0RVNYZkdXOUdLL011dE1nOWNxUHpJRFk2NTg3L085ekVJSXRKY1Y3?=
 =?utf-8?B?akZtenVDcStQVkJHa1lGZ0pSUGpiekdEcHlwV2VlZmxsZEp0WHhEVExBOFZQ?=
 =?utf-8?B?K3IxYXNlOG11ajdEclZTMVV5WVJIU2dxUEJBdEV2eUJiZlJ5SWtRTlg0empQ?=
 =?utf-8?B?LzdTSWVXRmZ1Y0ZzaExXdzBPZWVMamRtWGpjQkVtMUk0cHVFbCttZUdNRm5Z?=
 =?utf-8?B?VXJWTTMxR0h1bXNRT21OT1VzdG43czJQdFhBb1V2R2M0NW1Sc2MzbjlHdFBk?=
 =?utf-8?B?VXBkbDhJcndXd0dZa25DOFJFZncvVFdVMGk5Z1czeEMwdDBvOVFLMXFzemdu?=
 =?utf-8?B?S29pUlJxWG5KTGxydUY5ZHQxRnk3ZDJSNCtScFhnR0Zrbk9iclhld3A3SFdj?=
 =?utf-8?B?QWY5SUJLdFFOTDY0SVlVdGd6RUFKem8rMC9rektGaUFVeHZodWxpQjJqcmpr?=
 =?utf-8?B?bFpGY0NEeG13MFpmemJlYk5LVnFzNU1vWFJPZEZCWSs2N2xLMTFnNFpZZlJU?=
 =?utf-8?B?NjVaQ1NEWE4rNVIxNmsxSXJkcnFxRVVES0IvbXM2N2c3V3dLMjc2b2djVzhw?=
 =?utf-8?B?U25iMENzT2ZaY1A1RVZtbllZcmxPZENXbjVTNHQ4SFJ3UlZhbEdDWHVrOE5j?=
 =?utf-8?B?Q2JseDR2YXZFY3lGNlB4VnMyeTRHTFVibXQ5SFJ3eWtLeXBFdkdBbFMvdU9J?=
 =?utf-8?B?T2hGQjJjZ1RValpsdEdTai8wTll6cGhud3FTMkdNNVM1K2hHbHhFNk1aUHdS?=
 =?utf-8?B?ZVExQWZxZWRYRklNMG5FZWF6Tit6Z0thTmQxRUJLS2p4d1ZYQmYyeFFVOWNa?=
 =?utf-8?B?YXhXYWdwdUVBU2RLdHVMT2Vza0NNWWhpcXlLRTAwVVVXdjNUbEJJOGRhRFVD?=
 =?utf-8?B?cVRBQVBBVFpjeU5TbWNGN24vWkkrSi9CS3BjdUFsdWhMazFoSzJQL2JxcEFs?=
 =?utf-8?Q?pncuBnbzBt8TOHH/X5s3OyppOQ3haaOsMz2wrVCTwdIDd?=
X-MS-Exchange-AntiSpam-MessageData-1: K3+hvA6grIWqIA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 716f4e4f-0c9f-4785-2faf-08df4fbdd30c
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:14:41.9469 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3f7UZZQ2q0cUo6NMH7zuzQccPfE40DRtZjp8jnTVm+dbQgDleQJHPtuqf8j2w4TbwvuU0a7CdJ7rK1MeBQL5hg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4214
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 6:28 PM JST, Eliot Courtney wrote:
<...>
> @@ -113,6 +117,82 @@ pub(super) fn resume_gsp_rm(
>  }
> =20
>  impl GspBootContext<'_, '_> {
> +    /// Runs the handler of the load-and-execute event `event`.
> +    ///
> +    /// The command ID of `event` selects the handler, and the payload o=
f `event`
> +    /// holds the parameters of that handler. `bootloader` is the generi=
c falcon
> +    /// bootloader, which the handler of a `GMCAPI_CMD_EXEC_GENERIC_BOOT=
LOADER`
> +    /// event requires. Each handler is followed by [`resume_gsp_rm`], w=
hich
> +    /// receives `libos_dma_address` and `bootloader_app_version`.
> +    ///
> +    /// # Errors
> +    ///
> +    /// - `EINVAL` if the command ID of `event` is not that of a load-an=
d-execute
> +    ///   event, or if the payload of `event` is shorter than the parame=
ters of
> +    ///   the handler.
> +    ///
> +    /// Errors from the handlers and from the resume of GSP-RM are propa=
gated
> +    /// as-is.
> +    #[expect(dead_code)]
> +    pub(super) fn handle_load_exec_event(
> +        &self,
> +        bootloader: Option<&GenericBootloader>,

Same as the previous patch, we shouldn't need this - please check the
proposed patch below.

> +        libos_dma_address: DmaAddress,
> +        bootloader_app_version: u32,
> +        event: &GmcMessage<'_>,
> +    ) -> Result {
> +        let dev =3D self.dev();
> +        let command =3D event.header().command();
> +        let (slice_1, slice_2) =3D event.payload();
> +        let mut payload =3D SBufferIter::new_reader([slice_1, slice_2]);
> +
> +        let (id, result) =3D match command.id() {
> +            Ok(id @ GmcCommandId::ExecGenericBootloader) =3D> (
> +                id,
> +                GenericBootloaderParams::read(&mut payload)
> +                    .and_then(|params| self.handle_generic_bootloader(bo=
otloader, &params)),
> +            ),
> +            Ok(id @ GmcCommandId::ExecHsBinary) =3D> (
> +                id,
> +                HsBinaryParams::read(&mut payload)
> +                    .and_then(|params| self.handle_hs_binary(&params)),
> +            ),
> +            _ =3D> {
> +                dev_err!(dev, "Not a load-and-execute event: {:?}\n", co=
mmand);
> +                return Err(EINVAL);
> +            }
> +        };
> +
> +        result
> +            .and_then(|mbox0| {
> +                if mbox0 =3D=3D FLCN_ERR_BINARY_NOT_STARTED {
> +                    dev_err!(
> +                        dev,
> +                        "Binary of load-and-execute event {:?} did not s=
tart\n",
> +                        id
> +                    );

Shouldn't we return an error if the binary hasn't been started at all?

I'd suggest to apply this, then the r000 switch series can be simplified
some more.

diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core=
/gsp/load_exec.rs
index 374e851d2b60..1ecf4e4dd5e3 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -120,10 +120,9 @@ impl GspBootContext<'_, '_> {
     /// Runs the handler of the load-and-execute event `event`.
     ///
     /// The command ID of `event` selects the handler, and the payload of =
`event`
-    /// holds the parameters of that handler. `bootloader` is the generic =
falcon
-    /// bootloader, which the handler of a `GMCAPI_CMD_EXEC_GENERIC_BOOTLO=
ADER`
-    /// event requires. Each handler is followed by [`resume_gsp_rm`], whi=
ch
-    /// receives `libos_dma_address` and `bootloader_app_version`.
+    /// holds the parameters of that handler. Each handler is followed by
+    /// [`resume_gsp_rm`], which receives `libos_dma_address` and
+    /// `bootloader_app_version`.
     ///
     /// # Errors
     ///
@@ -136,7 +135,6 @@ impl GspBootContext<'_, '_> {
     #[expect(dead_code)]
     pub(super) fn handle_load_exec_event(
         &self,
-        bootloader: Option<&GenericBootloader>,
         libos_dma_address: DmaAddress,
         bootloader_app_version: u32,
         event: &GmcMessage<'_>,
@@ -150,7 +148,7 @@ pub(super) fn handle_load_exec_event(
             Ok(id @ GmcCommandId::ExecGenericBootloader) =3D> (
                 id,
                 GenericBootloaderParams::read(&mut payload)
-                    .and_then(|params| self.handle_generic_bootloader(boot=
loader, &params)),
+                    .and_then(|params| self.handle_generic_bootloader(&par=
ams)),
             ),
             Ok(id @ GmcCommandId::ExecHsBinary) =3D> (
                 id,

