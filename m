Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841D7606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lEA6Zy6n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B3LYoFHR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D470810ECE3;
	Thu, 10 Dec 2026 15:21:23 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D30810ECA0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:20:04 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAEX2Cj3228420
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:20:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=; b=lEA6Zy6nW5e6gfjJ
 cvv3lUsqo7sccOPnoKWGNB8fyklF2uwdOuTdpVKCLoEQ677xQ6JrkLje/Q8kyK4Y
 gRHvTEUBlY3R+/2DQl0VQE3ND5hsoRpFW/KoW4ivyXzmBeA6rX/QWdOKVlMQQMrU
 g5yCBZS/Ok3dsXjweCJdjiajdYy2ShtV9Mqkgu4wANKbXsyiSC0U/daAb3C7Wott
 S5+X21zmxXHHHd3n20xNdvCXaQeI/WQKtbjnA6JaP/kWWdZijhU/o8Pdnp0BFzrn
 Uk04kyPkJ68yAp0BhdmoeQdlqDBtC/yXhNUGQtUE5UQdIiquIpLlehVBGMxyOQrj
 GhcixA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg872e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:20:03 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923b512be02so30185686d6.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 07:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796916003; cv=none;
 d=google.com; s=arc-20260327;
 b=F9I5z745SUSP0QSTenlZlW41viJmWxa+XmpzUXOkz32pnp9FUcxpz7MOawwnjJ48qE
 at/CeHwk0q9V6IUOFl1ks2f47WiMCzTC6i+PdfWMDaXTC9luQrHdk+KkCTlXqw2NPrkR
 CE0cXqMMJkHWRYvMHUi7EhYdNdqO9FjCSQ+vSwtl3UDYGmGxjFx0YSHSOQM33/87Wauk
 QFtFIknds1pBZBml9ZLfPcIezcpqyVtpZNuY1GOUs5IWgWDA3aPhZgHRa9dmWs2UQnff
 Rjjm6viVLy/Pci1/WDzHolTy7qSOrY4fIqDWNyquIi3r0EwnPYVQHWWbGg7m3xctO5sU
 lx8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
 fh=DiPAdQj4x1vw0XWB6C+Vv/pc+TV1IHVU8BSy4vzt3PE=;
 b=pVD9L9OzArZDXNj8iLQ/EXDwSYFkC/xuqYrrPy5nrEvNTjzwMhHmdido4Xhi3EtBrl
 sTgibVabbMsy46prEmWO//ZaMQ84c0IYG+aOTa3kRh7HdZMFQttQ8+T+CQh+ziNOMvi6
 Htx0iRFULY4J8w8sbpjfUbjZTIUvMOr8oAkkim9TG04Jkd6wwCHqjI/A2uUwY0W2thpr
 co74XNCnK8kro4eatxhqHoBBIRTfPpu/beAJuxOGh1k8/6WPgPiEYFV0x6mKbSjtOTsk
 2gQxZ6DWnxSsaHjTI/7B92roBXk+BGHqynt2V5gIoG+94Y3FUi07cj7B9FAh0WKFtF2w
 4AEg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796916003; x=1797520803;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
 b=B3LYoFHRW3VY/oi3tFwxtyA7k3kQu47yJbhimFoWmmcgfNKbVu3IrRp10wf9lHEpnc
 SyGLOprNSMDfV/fW6DS3ITWTHWN9NsKT35XF6JjsNqe300MqlcgOfnaE2sE2T4g34Ofa
 +4uTSnQTtx4K8D0pa/TQYBriQYWhATNbvBvQLTvMNDkft6/stvkGlPCpXwHGO7vUozcO
 YoUFJA9ujvYbmD5jqi4c9fKe/pTf1wDDcTddNzcrFm6gxEYDs5Xn/msU8GM9y0FuQkaJ
 RO6lWoM1kdtmK+K2gUVPH1pmN28lVGVSMoWLS8EkHORIuHFMpio9bSYTfDoxkMy8QW26
 jUKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796916003; x=1797520803;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Qugcn3NAh2roM/8gcwfklqchh124yzNQFottKM/w/gM=;
 b=lMjvIhTOX/9pTMFuygxhTsXyqeL9BTA3/dGy3kYc7NPlJNNUZ0JFSNOrOh7s+CDpnR
 4xOiw2WFWlmFB2Pwhu5eMnJMNaTfPHoc2/LGGVxB50ozIBmG4weUZ/O+0Lvu7rElFvvV
 /ycP3S5yOKt01mljvmKxfA2OlcJmkzg3DK55PXxMgsCfH8BteOOQoUjo5z+wBFxp59SR
 l7pFddjb20WmIJV50LS/pcSoPJmWbG4vVjKSkrB5xBqFnLDEfdkE1iO24gHuavpu1J5N
 kpwmcX7jDbbKhC0PRHnafSVGcB4gq+c3CjNlcUlwi1STDl0aG7QSMYrmWjF2l+Ys5xlj
 xJOg==
X-Forwarded-Encrypted: i=1;
 AL+hErGJWn0B4RKJjCeqQZmDz+dWqL8rDHonVgeYcbfK2bOgidLBU5lvEc0BzRdx7KYUAwW+ddYPMRA5P1k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEAZ74IK7/W5i40Afg+nupNWbjndGyUjbnNjAsluvJHiz3Cbs+s
 DtjqcQVg4wy5q21DoP47JW58CDisNOZrYw9jmwn0+PCxTgSd6rta5qfsXnWEcjY2l016OmwdYZe
 dvdI0buQTRIV+8UPz29kpQyMQyfqBl2QRIRiQFkCjuROHYF/qqvW1JRZvjquciPCDpEIkcxEqda
 QXzIaQO+NAloWzQKX5JJSPLkR22mxnawjJW0MXntiWwM0peA==
X-Gm-Gg: AZFdTZein5g7r/2tCfsxjsKhpQx/9enbL3DKv1lILw5qr07KImTrPM7DzjPj+YqFl8m
 YEGzrFEZSmZoHXqwrOLoVBBGDBtbYzTPC+X8tiy4xVKJrd59tBWMe0uYiepBQl32ivEcLsEbvMD
 1O+nBoxEqWMW+0Zrgv3TfDOFdTZCKy1aQlnzqe7DYIDKdSO4oMvPcc9SHriLLlDoRcSMPapijjr
 2+n8vRtPi5gZOKSmtNkrO7dOmUd4C0x2sYDX6uyJm/8GWGsxcB04kwhI78Qzp6thybUpMdIStfE
 WU20dx5rF+JuLeW26WbEu+4Bbezx
X-Received: by 2002:a05:6214:29ee:b0:921:e1d5:9e53 with SMTP id
 6a1803df08f44-923c3709a1bmr99232526d6.40.1796916002425; 
 Thu, 10 Dec 2026 07:20:02 -0800 (PST)
X-Received: by 2002:a05:6214:29ee:b0:921:e1d5:9e53 with SMTP id
 6a1803df08f44-923c3709a1bmr99231906d6.40.1796916001878; Thu, 10 Dec 2026
 07:20:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
 <20261209215855.4142856-1-gabin278@gmail.com>
 <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
In-Reply-To: <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:19:50 +0100
X-Gm-Features: Aa3M54pnq1pS7X3zm5hA6cc-KaudbOv8egBXUJGTEy80az61yZf8OJayc2-uiW8
Message-ID: <CAFEp6-116rrC-kOGPQANXzdRQhGcr8HaxxPvCbcsoYLZSEF2BQ@mail.gmail.com>
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma_buf release
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Andrey Derkach <gabin278@gmail.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
 Gray David <3059305632@qq.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXwtwe5k+ZDEUW
 JgiumsUVRSuMngig+YAUF88/GjmmzWgleokJWB8leRcdAECT3nJUPAv100/ZZu3ucZg0kuxjcYl
 nXS79/CqkUl7pPVLqA1zLoFplzx1zITLjqcAeEHJG5uNpfQA9V9K08pt+ykydk7rk2iZSVZaSKR
 HAVnElP6NUFbeSeCz5YXP1UB7sdRh6s2U/mQp3m5ApMFwqD8Mp2qK76TSL4IV29ZbKGYhW0K9qL
 cJxUIu645Em5ZFLi2UjyzpWirwKEqLWO5+4tjoCb+MKYVliaQChjt3yyDvurqrhluqgmF98v1PN
 1iBnWtj+Vk3da5n0zJ5hRq8lYYMhrHcvvxMrzdzyg5QnwmUXZB/kJsfPuPuUKqP0Q5Qw0pauIFe
 Rk/9GWXmGlgyY4wZ+PKI621/P3iHFxPNk7jVTyqdy7mBcugg4A18s+KGLOWUqB9vUzeJMkelv/l
 5ArummU8ghbRAf/kduA==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ac323 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=ep4P4OGwIJwnF_A5NEgA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: IFm6XEEcnicU-slKMqPkGSPHmsjTuFRV
X-Proofpoint-GUID: IFm6XEEcnicU-slKMqPkGSPHmsjTuFRV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXxJYXslKwPiAI
 4Uv7TRMWaPJxKIO7LKN47a/+jonIrzupEkDviXFOcVeLx8ZzS/O9ksGJxVys+Ygrv6x41hPfy9U
 ZDmjzlVoDJeo1kH2jZ4Yx5qGLa89R/8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060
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

Hi Shawn,

On Thu, Dec 10, 2026 at 4:10=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> Hi Andrey,
>
> On Wed, Dec 09, 2026 at 11:58:55PM +0200, Andrey Derkach wrote:
> > On Tue, Oct 27, 2026 at 02:42:13PM +0100, Loic Poulain wrote:
> > > However, any dma_buf exported via fastrpc_dmabuf_alloc() stores a raw
> > > buf->fl pointer without holding a reference on fl. If the dma_buf
> > > outlives the device fd (e.g. passed to another process, or simply
> > > released later via delayed_fput), the dma_buf .release callback fires
> > > after fl is already freed.
> >
> > I hit this on an SDM712 phone (Xiaomi Mi 9 SE), on 7.3.7 with Srini's
> > "misc: fastrpc: fixes for v7.4" and Shawn's "misc: fastrpc: Keep
> > compute-cb devices across channel removal" backported. Stopping the
> > ADSP while a FastCV client waits in an invoke with exported dma-bufs:
> >
> >   Unable to handle kernel NULL pointer dereference at virtual address 0=
000000000000000
> >   Internal error: Oops: 0000000096000004 [#1]  SMP
> >   CPU: 2 UID: 0 PID: 6785 Comm: kworker/2:7 Tainted: G           O     =
   7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
> >   Hardware name: Xiaomi Mi 9 SE (DT)
> >   Workqueue: events delayed_fput
> >   pc : fastrpc_release+0x30/0x6c [fastrpc]
> >   lr : dma_buf_release+0x40/0x9c
> >   Call trace:
> >    fastrpc_release+0x30/0x6c [fastrpc] (P)
> >    dma_buf_release+0x40/0x9c
> >    dentry_kill+0x118/0x278
> >    finish_dput+0x14/0xa8
> >    dput+0x38/0x3c
> >    __fput+0x18c/0x2dc
> >    delayed_fput+0x44/0x58
> >    process_scheduled_works+0x1a0/0x308
> >    worker_thread+0x29c/0x3c8
> >    kthread+0x10c/0x12c
> >    ret_from_fork+0x10/0x20
> >
> > The faulting load is buf->fl->cctx->soc_data in the inlined
> > fastrpc_buf_free(): by then both the fastrpc_user and the removed
> > channel are gone. In this test the stock 7.3.7 driver leaks the
> > in-flight context and the user with it, which hides the bug; it shows
> > up once the v7.4 fixes free them.
> >
> > Your patch fixes the oops, but the reference cycle that sashiko-bot
> > pointed out is real. hexagonrpcd loads the PD shell into a buffer from
> > FASTRPC_IOCTL_ALLOC_DMA_BUFF and passes it as init.filefd, so
> > fastrpc_init_create_process() keeps that dma-buf on fl->maps until the
> > user is freed, and with the patch the dma-buf keeps the user. Every
> > user PD leaks again, about 30 MB each here(MemAvailable -36, -68, -98
> > and -128 MB after four CDSP runs; flat without your patch). Gray
> > David's "misc: fastrpc: hold fastrpc_user reference for exported
> > dma_buf" takes the same reference, so it should leak the same way.
> >
> > The direction sashiko-bot suggested works here. buf->fl is only used to
> > reach the channel (fastrpc_buf_free(), fastrpc_dma_buf_attach() and
> > fastrpc_mmap()), and with a fastrpc_buf that holds a channel reference
> > from allocation to free instead, two ADSP restarts with invokes in
> > flight pass without an oops and the leak test stays flat (0, +3, +1
> > and +2 MB).
>
> I hit the same crash on Nord when stopping the ADSP, and posted a fix [1]
> that goes one step further and needs no reference at all. The channel is
> only needed for soc_data->sid_pos, to strip the SID bits off
> buf->dma_addr. My patch keeps the handle returned by dma_alloc_coherent()
> in the buffer and passes it to the DMA API directly, so the dma-buf ops
> touch neither the fastrpc_user nor the channel.
>
> Could you test it in place of your local fix, together with the compute-c=
b
> patch [2]?
>
> >
> > Could you do a v2 along those lines? I'll test it.
>
> Loic,
>
> Sorry for the overlap! I didn't notice your patch when sending [1].
> Would you be fine with going with my version instead of a v2 of yours,
> if Andrey tests it good?

Yes, perfectly fine, thanks!

>
> Shawn
>
> [1] https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@os=
s.qualcomm.com/
> [2] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss=
.qualcomm.com/
