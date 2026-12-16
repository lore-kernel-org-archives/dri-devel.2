Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89339606A338
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POosl+cu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MeVzDbA4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFC7B10E447;
	Wed, 16 Dec 2026 21:54:45 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39BD510E447
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:54:35 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6dND325204
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:54:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=; b=POosl+curLsuSwGn
 FDAXc3gJ8dP0udq51gOGNtWa4qT4UkJq/4WjMS3cL1TcbU7592PMSXCNGLmv30+2
 8rPGNsIMfVdQZD4ubHXNeirhU/T7lD3Ro9JQdPkexcHWzJGDbtncdlDX6SJ/krPv
 EA37pvYwTggzSdLUIvaHdYc5gzC954VjwJSd7FqH3rqoYkO7geBSydSc3fAkpUAP
 jq4CxwUlRMiM2eIUlQZtczJz0cGHkTszdLx0V2Fg2DqNBFPJUbeBtq9sZCg0hpqq
 iDnApJFoIhfQGIbjRSMdtJX2yDRLf4xRJzOLl0ZQPOlXN2vj4RyrfXcsArLI8JIv
 nsG4cg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abcxf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:54:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5602d358163so1802081cf.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797458073; x=1798062873;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
 b=MeVzDbA4AWdDeY6LnFZLFmYfkAevZ1/HJYJE5+Qc9mZP8K+9C0vhh/3U29QjQCIaVE
 1KSSl6FkwGu5X/BEFX0R6FdCx4d5okoidle3Irl85nJDQUg/cq2vQ2bBj2VmFfyMPtfE
 JmgsFrPC9eBvfQwflHsE17bgwh8/zaXCYUaT8AfRNkINSXPbURrAguSMly/yj4MJ248B
 HyAxYR/1Q1r+0Lh8Wkpo2OyLeS/uR6PhMY6DW4qD13Iv89z2Co9D/Tr18aYae9RQ+nvp
 GKNexEnDDsAUlFy1EwjCPdkiU95wJQOULWy8j564wqS5FG8yOgcvFch9Z20ehA6aEKs5
 yWEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797458073; x=1798062873;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UOy/1/V6cH8VfzCAm7UEqCQEM9pz68Unu+b8BlOGP2U=;
 b=wtBjaoiEBUdtZobxiOAMbZXSmoIpVVo5ieKSpnzWBMuIZXmh0itvrVecYsA8NI02wH
 70S8dZX9ztZIP5251EPPJGkoHHEaHGnlNqnJSTiuknUS3fll9WpNns77MBlxWYXUK30h
 8syh9OBuX3FINxAq2zCC8IH18fZeYZ6GPGQmHw7asCj+03K+iajSmDqOk4bhPJia1Riv
 Il/yma/X7wQ1HL5i+/Brq32tkv+3M10l2Xjcj8HIgn+n7pkVwE2yvkxAwP1C0gv5QlpQ
 FAiG66P1A4QQBG82OPzA3menp5CNiuF2hs9JK7MWSbp9NcpfvaZMYcclhp9sLdr9kvpY
 MiGA==
X-Forwarded-Encrypted: i=1;
 AL+hErFj3ArxVCGKVIDJQWh9dSJ5aod2l9sXoZj1aMZ4OKnuK9EBgt5JFrwho2hlPD87A8R/E97Ri+/hxRE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEx9hn5OnEmUZVaE9rPBbMLJnB2V7fpe1papFZQamKxltPFLxQu
 2O5SRlBAeFMakxVKUys6KeOI1z5SQs25gOxSCiWLBboHCC3GFe1kBDLSkux4s+GI3nHjyLuz0JS
 gFmW9NlrjjBQSi1VoDHe+6VUNG56ICU2JFl4yOmgLT5xlYcAfdxOvEzZSx+IDDq0p3yjvlJI=
X-Gm-Gg: AZFdTZeRvd+ak4HwLY61iiuZvVoDnjRqm42lBKqzvggmZLceXudsOoXeIC6QSGtC5bo
 M2L9IIgZwIEEjtoQ9i2Ts5uldBWdAz2526mTTLVSa6FKaxRdQpvWhHTqZOnIVdemG1SAhNbnvnG
 9j9yBhbj/Sv/XIpQHFJzgzuCc3j4MMM/OvjySpRs95KJFPFarRs+PATFnraG2lRSh82Dr6wgP9/
 /DRhm06Z5udGK2kiv36k0w/KiLA8EK+CQriQiEQXwXL4PypFiWThZPgtcVK3HlEN+Vz0rRmQsDH
 L5+k5AHi1gv9q3uo0B19KP3yxbXHgLXuK8162UAbamlub8hFqsLQKFk0g/3NzvXw5RD/iyp0flC
 ZOomIiMoRR83GxphwH2r1AWaNwk7ZnnzZDlEGbrS+2i96hAPMjjjrBB4f1NKyIR2miBvjYCN085
 LCWI39FOLfoZ3SU3WnEDY2Kr2M2SKel53Y62TQvMq1yp1RXCmVqKfyjf+x5PubbYVQymnU7y7gZ
 4XSiX4=
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id
 d75a77b69052e-5603fe3a1e1mr60240931cf.24.1797458073434; 
 Wed, 16 Dec 2026 13:54:33 -0800 (PST)
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id
 d75a77b69052e-5603fe3a1e1mr60240581cf.24.1797458072912; 
 Wed, 16 Dec 2026 13:54:32 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr.
 [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c8d4sm225150895e9.4.2026.12.16.13.54.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 13:54:32 -0800 (PST)
Date: Wed, 16 Dec 2026 22:54:30 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Pierre Fur <piero.fur@gmail.com>
Cc: srini@kernel.org, ekansh.gupta@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [BUG] misc: fastrpc: use-after-free of compute-cb struct device
 in dma_buf attachments and buffers across fastrpc_rpmsg_remove()
Message-ID: <ayMIlmrIwHJdMIxK@tern>
References: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b23089a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cDO-VHO7k4PpLMbyTd0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: wt8diMeQqj3KyPpr7oTdgGNZ6IFlJw-c
X-Proofpoint-GUID: wt8diMeQqj3KyPpr7oTdgGNZ6IFlJw-c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX4FVF2on8Kklo
 sHbcbMsDS6RZEqrDx/vftpGk7i72kUlQR/sYxTz6IP7KZstVXwg9Vrk66S99OEwOkCSmLAUoIMx
 P+SNbFSIspJM9pGWOC7I5H28FS8YclM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX7+6gptCQepCd
 QIzGfdMosBTT4rjMag3EoByOTb1U9HysYsBl6t3ZgH0NPai2S+mszyds2+bSyokWa+AE9O5dde9
 +TRRNmfknYlGmJvIdr0V/51exefTJgXMv68Na5H7tilx5ue64YBvkJPchuEq/DemYgtj3ERPcor
 x2zCGwlBIVLpicUjlquCN/if523FnSdjvn5ZbSXefiUa2zPNO0vAJoubvoP3SurDgvcL9u6SvjP
 wf6x52marfp8OcfEVV8HBwn/3HrB7z1B48QIiQ0RQqgWGN3KwFGRiX1TMrFcvq1hYSW8u1FkIUj
 ILJfr/F2fwU/C106EOMSPRo0L8zJW6mIBC32xjDt8SgpcwKkmDo5Kdx20Z1ERa84CHqvrmrNstC
 TT47sLVDgxhBy0yZB6+v+pP3kVCQFs7XBoxhpWkiZSBGRwv5flz9+026tBVb9/uU8KjvRs+zsHJ
 /kByDioFwTeicbfbxSQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160087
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

Hi Pierre,

On Tue, Dec 15, 2026 at 06:28:15PM -0600, Pierre Fur wrote:
> Hi Srinivas, Ekansh, Loïc,
> 1. STILL UNFIXED in mainline (torvalds/linux HEAD d2aa638ce218) and
>    linux-next: fastrpc_rpmsg_remove() destroys all compute-cb platform
>    devices via of_platform_depopulate(&rpdev->dev) (or
>    fastrpc_cb_devices_destroy() -> of_platform_device_destroy() in
>    linux-next) while surviving struct fastrpc_user instances, their
>    dma_buf attachments (fl->maps), coherent allocations (fl->init_mem,
>    fl->mmaps, ctx->buf), pending ctx->put_work workers, and exported
>    dma_bufs (FASTRPC_IOCTL_ALLOC_DMA_BUFF) still hold unreferenced raw
>    pointers to &pdev->dev (sess->dev).

Thanks for the detailed report. Shawn's "misc: fastrpc: Keep compute-cb
devices across channel removal" fixes this: the compute-cb devices are
now kept for as long as the module is loaded, so buffers and
attachments released after a restart still have their device and IOMMU
domain:

  https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/

It needs c3902eece111 and d344069044e1 from linux-next.

>    Note: This may also relate directly to the active v7.4-rc7 regression
>    tracked against 5cb8f2410bee [...]

It does: that's the other half of it. Even with the compute-cb devices
kept, the channel is removed before the remote processor is powered
off, so the buffers of the invocations in flight were freed and
unmapped while the DSP could still access them. On a Glymur CRD this
made ADSP recovery fail with SMMU faults and a NoC error. I just posted
a series that releases them, and the Audio PD remote heap, only once
the remote processor is down:

  https://lore.kernel.org/all/20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com/

> 2. FIXED in mainline v7.4-rc7 (not yet in linux-7.3.y): [...]
>    leak ctx -> fl -> fl->maps permanently.

Note that 5cb8f2410bee and 28b1f55cba43, which fix that leak, are
tagged for stable; without the two fixes above, they turn the leak into
the use-after-free you describe (and into the failed recoveries I saw),
so a 7.3.y backport needs all of them.

I tested on the ADSP of a Glymur CRD only. If you can, it would be very
helpful to test the CDSP stop/start scenario from your report on your
OmniBook, with Shawn's v2 and my series on top of next-20261215 (which
also has e1fc47d7e665, "iommu/arm-smmu: Work around Qualcomm SMMU-500
TLBIVAL granule issue", which I needed for FastRPC to work at all on
recent trees). A Tested-by on either series would help get them
merged.

Thanks,
- Loïc
