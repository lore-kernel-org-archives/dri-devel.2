Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC0C606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i6nadyMB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaZ+4pZ8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D17010E901;
	Thu, 10 Dec 2026 15:10:12 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9883410EBE0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:10:01 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BADU9Kg1282587
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:10:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=+bCD13TyNpgibQHRdmzGWVX1
 ZQw10jMLiGojGKdu2lg=; b=i6nadyMB4F+Pmzzz8nZQRtFnnMj27lTykjmMn1UQ
 fmox/I4kMyNqLgd5y+wPo3E/+dTMTkXn6Bgft3kAIUIs0yJxqpO/PCdkgPoew40j
 4yPD39KifdN6HlolitEHizw1hhMFlYEh4V+uVY3cVaxsNVb78sH8UFq2bryh8IHW
 uzLr5poJJL81Em1apAQDSqhrsTRXmQ1Tr8gNMwK0sQqePkhWm7co02oFoFGI2DSg
 TGz9iHHVtt1RTfeox8QZmhCdkYbQmB7BeXh9JxTWwPyJC52+xfoByQKUjG2+EqDH
 9MOhJUoyEoFlRBXti4SignJNWEt4KhlrcFPepfkjP5cTCg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw168dh0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:10:00 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5d5f0e191so1720650c88.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 07:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796915400; x=1797520200;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
 b=DaZ+4pZ8eR3e5+7Dhr1nf4SmhZVrwmmxLZVoStIFRZdy1kFiC7V9rPYJzmkrOAvU4p
 jxqjLenCDqs+MB5oJZfdUfnCJB1C211c2JOdM7ukdCgjz/XpvPzRKYukGwUxvyw+GNik
 GlPOAOxt+tEvPXeF0Fi0BxvwlcM9d0O9arGztFLAZMZPG7C6ZfeeV73ZaHKl0JTeaIyz
 PvnfnkT6eHlHQN7ofEm8ntiIKPldXM/b1io2yr/gigf4H1Cb/IIn92MiuSEA9g5Pj0vb
 tkpLfX9oZOM8BvcCRKosW791McAI9pQRH4Yi06mXkiBdzIizE2pQuXptNNx8g3iG1iXZ
 7fyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915400; x=1797520200;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+bCD13TyNpgibQHRdmzGWVX1ZQw10jMLiGojGKdu2lg=;
 b=UDlr0WP93IY8ZWdTuz9T/HqCtqi85jBzUfNo7gIMNDmZwURQpFlXm6feB+/QnwYfLZ
 BwzUr6FJoj7gDiAbyqcF+lOc/1OKYhDExm9lGPilCSYqu4XOikR9hHuDNhm57rTUPrRj
 Cg34n71V4xdWSUnM8NvzSGW/hknsWJuS6gh5j3vDTFabK/0lpy4qBm6AXbe4znHrzf4j
 OIZ0r6UCkQu3CKdXt2DqmVWCgVIE9MRGjqiH23wI/jvqkW31OwlczfYQTbJo+O+xV7zj
 1TtK24ZuS1uxn5rvEyr7l+E3Y0H0ntQuTR+Y7g27kyG06DJdMdoWQbo6HegaKE0b+C9A
 lpyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFv4ggJi2u7nlhXfXGl+a/kCwu7sW7YRpv4uA/H/VPPb29iakqWrY0a9vFrbkrVlrtanuhiiS5aBjQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8FwWT5IIjjfkb/VEMm0UBdQwSP1Muac9vJKM+yEs/99Dk16d2l
 8dNn4vtxIDduHHjInZ/Ztmt6W7NHeJm1vlK9zpeXuRIVVn5aQh5siqqjK1oZxJmR1VJme6Qh3BR
 L+lRuTRJdbqOjMDZQ8l0zUJsn51mMuEwKyOi2aWBsnWeQRJcZ3o8R8U6aKAtQzKjuamUZldg=
X-Gm-Gg: AZFdTZcr1u5PEYxQiMXI+GDJgZbPOVPZaf4fxsVn8noCwQxuR0BGrgsWyR99Az0Iiew
 aTRafSRIDfNmp01aI9JKWhbcu9/OsUxQP6Wr/+re/Pw4RfHaHNIw+AjOyJJkkqfajEpsqdXtTmV
 yAO3D8H3troq5KMPtkczyG4xOmQ40u0RosU/j3sBXhJV2/tbIXoTgoS8UYqfOtNT9a22PO+7jP8
 CUCBNQ5S/pjzxXdy0C6rQBagQyA25I/YNT838L/RYpn7Q5VucV5WQc6uc2PRC7tF8RPL0QJQjiz
 ezdTRcjDSdwsPKtfTDtei2J8elqNI0Ena/wl0IgCE8PBU1IbthcA0U3UpPBEY52LgNeurzfBYIb
 8hkBIuN0oTdsCqNShFrjDaDuejc3SAnTza11UM3YEwibmhlPPSs3E9/YO7QcYqBNuLZFNc9G8PA
 LbE771Kf+v7uX0AcA=
X-Received: by 2002:a05:701b:42cf:20b0:1a8:4997:65f6 with SMTP id
 a92af1059eb24-1b5fe890c48mr5394948c88.20.1796915399915; 
 Thu, 10 Dec 2026 07:09:59 -0800 (PST)
X-Received: by 2002:a05:701b:42cf:20b0:1a8:4997:65f6 with SMTP id
 a92af1059eb24-1b5fe890c48mr5394917c88.20.1796915399377; 
 Thu, 10 Dec 2026 07:09:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b614b11af1sm25433c88.1.2026.12.10.07.09.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:09:59 -0800 (PST)
Date: Thu, 10 Dec 2026 23:09:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Vamsi Krishna Gattupalli <quic_vgattupa@quicinc.com>,
 Gray David <3059305632@qq.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma_buf release
Message-ID: <axrAwK9TbMRbkbQb@QCOM-aGQu4IUr3Y>
References: <20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com>
 <20261209215855.4142856-1-gabin278@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209215855.4142856-1-gabin278@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX7pmruxFLSdaa
 gFItqednHpyCGi6Jqvo/p8TLTdllOj0t+FG1VvfsFjihNZTV/iO0iwPiVP/mCoCnn9yrsPRfuf2
 emOsxSaWn0ryzKwEQ6iFUbX/sMDA0GM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfXwGCYqjRK6oAI
 Ivl6rlT2fSU14Rqz+x3RVjHCdkFQkoC2LJm6zFR1iitnI7Na/1cpQDgi9SqCIcZxht1XcWLWL/q
 WQ/qo0gn9+BLFliIxhGOy0c8jX7r5KMYvwdvd0vH6mfzOq/bWPZm49FEd8q+FPtuBUZjC94yCz4
 sks/DpJ3Kf8oyOErqThaJhiQDXV+RhkOEaynpCmIY4DsE+vpyMkIKZil1oe2f0l4rL2cejYnPsK
 aijUqL6uLjdETsGQBx42PlnBs3vM8udBX4QupL1bVe7YUW3sERgIL01Ij+qglbLrraerwBNtses
 GxeGKq/id5W51u/tn6L9OEAJGMp9YXKZCAwMCVxqlA4v8v3ePKGpZ7k+B+OczI7GoMh/SJ/32IP
 hz6yzOR2whmsxrriJjOz+o3KA/AHkBMIZkOxFGA7Lidq1oSO5Y0Cum6JwozeiPUpDP03zxqs48T
 AehiamqsvMci4P7XsIg==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ac0c8 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FsV0zD2-Yl0jNc7E0ZAA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: STA6ZvyoVcYUEFuJSzmhQUaJeNkvti2s
X-Proofpoint-ORIG-GUID: STA6ZvyoVcYUEFuJSzmhQUaJeNkvti2s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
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

Hi Andrey,

On Wed, Dec 09, 2026 at 11:58:55PM +0200, Andrey Derkach wrote:
> On Tue, Oct 27, 2026 at 02:42:13PM +0100, Loic Poulain wrote:
> > However, any dma_buf exported via fastrpc_dmabuf_alloc() stores a raw
> > buf->fl pointer without holding a reference on fl. If the dma_buf
> > outlives the device fd (e.g. passed to another process, or simply
> > released later via delayed_fput), the dma_buf .release callback fires
> > after fl is already freed.
> 
> I hit this on an SDM712 phone (Xiaomi Mi 9 SE), on 7.3.7 with Srini's
> "misc: fastrpc: fixes for v7.4" and Shawn's "misc: fastrpc: Keep
> compute-cb devices across channel removal" backported. Stopping the
> ADSP while a FastCV client waits in an invoke with exported dma-bufs:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
>   Internal error: Oops: 0000000096000004 [#1]  SMP
>   CPU: 2 UID: 0 PID: 6785 Comm: kworker/2:7 Tainted: G           O        7.3.7-sdm670-gb65b5a2fdccf #9 PREEMPT
>   Hardware name: Xiaomi Mi 9 SE (DT)
>   Workqueue: events delayed_fput
>   pc : fastrpc_release+0x30/0x6c [fastrpc]
>   lr : dma_buf_release+0x40/0x9c
>   Call trace:
>    fastrpc_release+0x30/0x6c [fastrpc] (P)
>    dma_buf_release+0x40/0x9c
>    dentry_kill+0x118/0x278
>    finish_dput+0x14/0xa8
>    dput+0x38/0x3c
>    __fput+0x18c/0x2dc
>    delayed_fput+0x44/0x58
>    process_scheduled_works+0x1a0/0x308
>    worker_thread+0x29c/0x3c8
>    kthread+0x10c/0x12c
>    ret_from_fork+0x10/0x20
> 
> The faulting load is buf->fl->cctx->soc_data in the inlined
> fastrpc_buf_free(): by then both the fastrpc_user and the removed
> channel are gone. In this test the stock 7.3.7 driver leaks the
> in-flight context and the user with it, which hides the bug; it shows
> up once the v7.4 fixes free them.
> 
> Your patch fixes the oops, but the reference cycle that sashiko-bot
> pointed out is real. hexagonrpcd loads the PD shell into a buffer from
> FASTRPC_IOCTL_ALLOC_DMA_BUFF and passes it as init.filefd, so
> fastrpc_init_create_process() keeps that dma-buf on fl->maps until the
> user is freed, and with the patch the dma-buf keeps the user. Every
> user PD leaks again, about 30 MB each here(MemAvailable -36, -68, -98
> and -128 MB after four CDSP runs; flat without your patch). Gray
> David's "misc: fastrpc: hold fastrpc_user reference for exported
> dma_buf" takes the same reference, so it should leak the same way.
> 
> The direction sashiko-bot suggested works here. buf->fl is only used to
> reach the channel (fastrpc_buf_free(), fastrpc_dma_buf_attach() and
> fastrpc_mmap()), and with a fastrpc_buf that holds a channel reference
> from allocation to free instead, two ADSP restarts with invokes in
> flight pass without an oops and the leak test stays flat (0, +3, +1
> and +2 MB).

I hit the same crash on Nord when stopping the ADSP, and posted a fix [1]
that goes one step further and needs no reference at all. The channel is
only needed for soc_data->sid_pos, to strip the SID bits off
buf->dma_addr. My patch keeps the handle returned by dma_alloc_coherent()
in the buffer and passes it to the DMA API directly, so the dma-buf ops
touch neither the fastrpc_user nor the channel.

Could you test it in place of your local fix, together with the compute-cb
patch [2]?

> 
> Could you do a v2 along those lines? I'll test it.

Loic,

Sorry for the overlap! I didn't notice your patch when sending [1].
Would you be fine with going with my version instead of a v2 of yours,
if Andrey tests it good?

Shawn

[1] https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss.qualcomm.com/
