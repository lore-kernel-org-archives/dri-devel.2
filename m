Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D935D606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8yTwOGv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5933112CEB;
	Fri, 18 Dec 2026 08:34:44 +0000 (UTC)
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com
 [209.85.219.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E319510E5FE
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 19:09:48 +0000 (UTC)
Received: by mail-qv1-f45.google.com with SMTP id
 6a1803df08f44-921d253bb28so9592056d6.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:09:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534588; cv=none;
 d=google.com; s=arc-20260327;
 b=C7tOsk5kA2pZ4wjdUDn575er5RDkDI68tOAGbB0QT/r51nU1QqTYrc1UaVbfo2rK6W
 lqhlnhy5gXr7u3eoaiI6SEPlzp3xXCxS9hEFan7+8nCxaKg5eJ8VefmTfnfnkOFHdx0f
 Tnntl5yAtRU2ZIZQAyw4tGieEeppchqi4yk2Y3xMf8vaZgrKGooPv96W5jQyljzVw/yz
 IZvjtiLf+COqb1TF7L+lOHFMlYPEPnVLu9MUJqpUcrWJxMuqd5OhsMchrztXH5f5lrWb
 zha+1gD8JbRMJmtopcl7S8UUzpan1zO/xtaExSwRn6zNg/k4tcxafiH477T9gJrJ+F1+
 5rew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
 fh=B8mUMEKtxyDLuX/tm+tCc8uDYE5bZqMP5pHWlPvdHtE=;
 b=IzdwFHAMnbjDKisHp+OkjQKn+qJ4hLXxAutOwmyw0EMFYhh+oOfCMpunmaRyhw8oIK
 XhLEiOVyU69GjSprUlGG6gDyGb9hvqkQOCqoJOmtQcPkTDPEH/mWjsm/y6HiiFXiq8y2
 whb6tr+GpgP8c97d4Jkpla4TmGTwjq2laW+4zmWTSTjrsGvEQheXwXU95vahHIRACIU4
 jDhLodMENmvlnTGfHo0z/ZSVeuI1hCVjRHgrMQOS1k9X4YItiGIxje+K+Bwcf3+++6kt
 Hos3D0V+r1P90CUedwX/x7asj9LW0oILxRK2sauBufcHkTBB8cXHCxOMxjMV1CqoCAV1
 /Uuw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797534588; x=1798139388; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
 b=W8yTwOGvwOAhtuE8euAmqjMD2f1WOozQsPzGimVhQsiTcCQgZNwduFKqMq6bKvZhaU
 pd7oivoiZIomB13K9xz5dYZtGJUd2KMbVfp/Z+OL1uYCHE9dsIqGC/Yy/bZfkePn8CwJ
 F1P6WYgDGrjawpJwktx/5MC9jZCJEklgK85zrhXQytNarusgXAieV8vi5r4LTrs/i93B
 xehlQ+bR/nbOcauQ9/7HDbcoK1V8vzTFozYKvq6I0BV2IFLh2Q2zKQopHO+NL3pWCDGs
 3JAdIZ4+cxCTYVjPF/HwAhydB8L7BTIvkFexmET8AgI1s3aY5nozzY9bDfQ2Ck5Yb1Ky
 5//A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797534588; x=1798139388;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pJGw9OPXJiBhSbZysUr9nzS2dyacrxpdYQusdl4XYOg=;
 b=NuVWYUGSfLNF0/HDG/oNWB2D2RFcj9nw6OgJsbEQyRnepXv18F4MpRlGZ46r3QOTXf
 Y2KPJxXBNynWHsdcTbLJEJHlXtwAbYVkxuQmbGJqQC0kmOUHDjfCInSvZOl0EJCkk7/e
 0CMuwlRvK2ZZw83BamzQbax6uw27TFdpBx8BsbvB+qA9fDTwScEeRTWfJrehHLOq6UQD
 2XDve/PPRdVYqcVZJwZ4NI9yMvpda32ui81VNErl7Zc70OCcsjmdHLQw2Y0LLs9ec6mC
 hG3NHYdolICtfFi874NMKvnlnDE2Jww5UfkAS+MgXbeaMXAsDDjIwWSDyHZqziS6azSB
 oY4A==
X-Forwarded-Encrypted: i=1;
 AL+hErEi0ZsfY0pe96qAsfPKit7oyZNYm6knByVXRVeuq2zy+/hzo4A6kSvL7CZvbmgHXEPZK3fPAbdPJ+o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG43rJtV9e38vpEkfTwNcGXNxIn4YjDSDICmCIvo5Y++JKSChlr
 j+axiKrUMRYnmg1NhK/bri9qo2p9lHYXAi/sqX3EJ3E0SpMBPu2/jkdUdZySwATgZRxFAn5qIZj
 VPlAlXEYpIF+ENNuo1QrIkgAgjiqJdbA=
X-Gm-Gg: AZFdTZcas+RD6p92EngkIhBR2X8AA4WQ7iA4ozqow858l8CCuehpL3qFhBNOMlpUFqQ
 afYfIMYgnmIrkpnpgXJJT+f4ANxmPYmCs3zhufHHZX35bsBiQqIAFxAZmdmzA6nJ9eec/eDR2Uz
 CY/8yO2htTCmXDe1C6fhQIbVpBiqdgUA0OHnDsOaIkX4FBIzV7WXDDeEKmtOpyEkfU4K7wnF9RU
 1mOVBeDKWCrKY6acXrfbKUI+YRJN/EZ7PCfkmG06LgarvN+KFXobUGGz0RqWLI6ztcsRJdc+CyG
 7J6gFtckjv5IiS1hWx05xjCXxLsIC9esJ9OSV14i+6V0TsMpcvE/33UmLK3ST91IfDWXTGnG7Fr
 A5mSq3wXFoYNd0vwMVJshHRzSDS2se971KCqTgwZBRWmSirYEBnadp1DFJQ+PW3/cpnCXwX+O4H
 XHkXDuqStFXwXhd4ctSY4qWG11fch9apm5N7/aByGqccN9HJPImolsg9M1YUsGpiApEiza0KDIY
 JfECA==
X-Received: by 2002:a05:6214:4a90:b0:921:2fb5:2fe6 with SMTP id
 6a1803df08f44-92453372b24mr50917686d6.34.1797534586827; Thu, 17 Dec 2026
 11:09:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAEKsbxKYQzZNjzYvpCptTtgz7=+hxA0sQJU5tU06=ivTCLTo+g@mail.gmail.com>
 <ayMIlmrIwHJdMIxK@tern>
In-Reply-To: <ayMIlmrIwHJdMIxK@tern>
From: Pierre Fur <piero.fur@gmail.com>
Date: Thu, 17 Dec 2026 13:09:35 -0600
X-Gm-Features: Aa3M54p5qavgX-sNRroZfs1tzwnnvbjuxW7RVqOqGXo7nF72a1hr6X0R0kQ19Vs
Message-ID: <CAEKsbxKeDXE3oeSxXBg99Dv2z-2rX2hBkWgk62qHoWMfGV=hwQ@mail.gmail.com>
Subject: Re: [BUG] misc: fastrpc: use-after-free of compute-cb struct device
 in dma_buf attachments and buffers across fastrpc_rpmsg_remove()
To: =?UTF-8?B?TG/Dr2MgTWluaWVy?= <loic.minier@oss.qualcomm.com>
Cc: srini@kernel.org, ekansh.gupta@oss.qualcomm.com, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev, 
 shengchao.guo@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lo=C3=AFc, Shawn,

Tested both series on CDSP on an HP OmniBook 5 14-he0xxx (Qualcomm
Snapdragon X Plus X1P-42-100, Hexagon v73 CDSP, out-of-tree
x1p42100-hp-omnibook-5.dtb) running next-20261215 (25e3826fd0e2,
which includes e1fc47d7e665 for qcom,x1e80100-smmu-500) plus:

  - misc: fastrpc: Set .owner =3D THIS_MODULE in fastrpc_fops
  - Shawn's v2 1/2 & 2/2 (with the probe error-path conflict against
    5bdab8e3f765 resolved as you described)
  - misc: fastrpc: create ADSP duplicate sessions before registering device=
s
  - Lo=C3=AFc's v1 1/4..4/4 (fastrpc-ssr-defer)

All CDSP tests passed cleanly with cdsprpcd and background CDSP clients
active (~2.7 GiB of live system dma_bufs across ~87 compute-cb
attachments):

1. Exported dma-buf close order (Shawn 1/2 & 2/2):
   - Allocated a buffer via FASTRPC_IOCTL_ALLOC_DMA_BUFF, mmap'd it,
     closed /dev/fastrpc-cdsp first, then unmapped and closed the
     dma-buf fd =E2=80=94 both without SSR and across a CDSP stop/start cyc=
le.
     No Oops/UAF.

2. Mapped dma-buf + /sys/kernel/debug/dma_buf/bufinfo across CDSP SSR
   (original Oops reproducer):
   - Opened an unsigned CDSP PD, mapped a 64 MiB /dev/dma_heap/system
     dma-buf via fastrpc_mmap(FASTRPC_MAP_FD), stopped CDSP via sysfs
     while keeping the PD and mapping alive, and read
     /sys/kernel/debug/dma_buf/bufinfo while CDSP was offline.
   - compute-cb devices stayed registered across the restart (no
     re-probe / IOMMU group teardown), bufinfo read cleanly without
     Oops, closing the client freed the 64 MiB buffer cleanly, and CDSP
     restarted and passed FastRPC round-trip tests.

3. 10x CDSP sysfs stop/start cycles + 3x CDSP crash recoveries via
   /sys/kernel/debug/remoteproc/remoteproc1/crash with active CDSP
   FastRPC invocations in flight:
   - 13/13 recoveries succeeded cleanly (all followed by 500-call CDSP
     FastRPC round-trips at ~76-109 us P50).
   - With dynamic_debug enabled on drivers/misc/fastrpc.c, every stop
     and watchdog crash logged deferred context release right after
     shutdown (~28-38 ms after -EPIPE):
       fastrpc: cdsp: released 2..11 in-flight contexts
       remoteproc remoteproc1: stopped remote processor cdsp
       remoteproc remoteproc1: remote processor cdsp is now up
   - Zero Oopses, zero SMMU context faults, zero NoC errors, and zero
     leaked multi-MiB dma_bufs across all 15 total SSR cycles + 10x
     mid-invoke SIGKILL iterations.

For both Shawn's v2 series
(20261213144138.99522-1-shengchao.guo@oss.qualcomm.com)
and Lo=C3=AFc's v1 series
(20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com):

Tested-by: Pierre Fur <piero.fur@gmail.com> # HP OmniBook 5 (X1P-42-100) CD=
SP

On Wed, Dec 16, 2026 at 3:54=E2=80=AFPM Lo=C3=AFc Minier
<loic.minier@oss.qualcomm.com> wrote:
>
> Hi Pierre,
>
> On Tue, Dec 15, 2026 at 06:28:15PM -0600, Pierre Fur wrote:
> > Hi Srinivas, Ekansh, Lo=C3=AFc,
> > 1. STILL UNFIXED in mainline (torvalds/linux HEAD d2aa638ce218) and
> >    linux-next: fastrpc_rpmsg_remove() destroys all compute-cb platform
> >    devices via of_platform_depopulate(&rpdev->dev) (or
> >    fastrpc_cb_devices_destroy() -> of_platform_device_destroy() in
> >    linux-next) while surviving struct fastrpc_user instances, their
> >    dma_buf attachments (fl->maps), coherent allocations (fl->init_mem,
> >    fl->mmaps, ctx->buf), pending ctx->put_work workers, and exported
> >    dma_bufs (FASTRPC_IOCTL_ALLOC_DMA_BUFF) still hold unreferenced raw
> >    pointers to &pdev->dev (sess->dev).
>
> Thanks for the detailed report. Shawn's "misc: fastrpc: Keep compute-cb
> devices across channel removal" fixes this: the compute-cb devices are
> now kept for as long as the module is loaded, so buffers and
> attachments released after a restart still have their device and IOMMU
> domain:
>
>   https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qu=
alcomm.com/
>
> It needs c3902eece111 and d344069044e1 from linux-next.
>
> >    Note: This may also relate directly to the active v7.4-rc7 regressio=
n
> >    tracked against 5cb8f2410bee [...]
>
> It does: that's the other half of it. Even with the compute-cb devices
> kept, the channel is removed before the remote processor is powered
> off, so the buffers of the invocations in flight were freed and
> unmapped while the DSP could still access them. On a Glymur CRD this
> made ADSP recovery fail with SMMU faults and a NoC error. I just posted
> a series that releases them, and the Audio PD remote heap, only once
> the remote processor is down:
>
>   https://lore.kernel.org/all/20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdb=
c0e1@oss.qualcomm.com/
>
> > 2. FIXED in mainline v7.4-rc7 (not yet in linux-7.3.y): [...]
> >    leak ctx -> fl -> fl->maps permanently.
>
> Note that 5cb8f2410bee and 28b1f55cba43, which fix that leak, are
> tagged for stable; without the two fixes above, they turn the leak into
> the use-after-free you describe (and into the failed recoveries I saw),
> so a 7.3.y backport needs all of them.
>
> I tested on the ADSP of a Glymur CRD only. If you can, it would be very
> helpful to test the CDSP stop/start scenario from your report on your
> OmniBook, with Shawn's v2 and my series on top of next-20261215 (which
> also has e1fc47d7e665, "iommu/arm-smmu: Work around Qualcomm SMMU-500
> TLBIVAL granule issue", which I needed for FastRPC to work at all on
> recent trees). A Tested-by on either series would help get them
> merged.
>
> Thanks,
> - Lo=C3=AFc
