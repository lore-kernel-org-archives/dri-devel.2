Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9E3606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsZaz239
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8F7310F0E8;
	Wed, 23 Dec 2026 08:47:06 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62DA210EDD5
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:41:49 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38acbc73b74so1305092eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797957708; x=1798562508; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vhsCDuedLe4kpY/djW39CsOrH7himUNHbeXc3BGbjIc=;
 b=LsZaz239WX27p2/zvL88vzBg979P8wIE6Z3rEHv6Ct6RpIqt/RCDWWKFwefZ6dUgaN
 0wFj6u/GXBKBCjfZC6Vv1rZBJbXmKAwP3FcMDcxrnwPXf4XJih5QWZq/XynlmBW6Qotq
 Vzjk8R84F02siKNfPBJ3TFJ9nhv3eawbYZosSAY7DNMooJJq9rMTKscn5aLooElJdRIp
 nbYyrGQ+m4RydvCnSf4+FhHIFU/6nvu0l2u737LHCQrfPByONPH+tgEMfwYVnReU7FaV
 9UpY7uV9rb4pxJldVKckasFDD78mCzkdeapC67TRi+nAgvrrP0/X+PPavHat6NI9v1Qh
 Yqag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797957708; x=1798562508;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vhsCDuedLe4kpY/djW39CsOrH7himUNHbeXc3BGbjIc=;
 b=jIZb5PoT1zXqFSWh+9aO6KNmd/rVVWpdnt7hyRHOUe95sQ7TSPfOjbm7O+dimJ8/vR
 xLIi/VAgid7uJZXrbBIOMSyMud3O5aWWLDoRxDufTYAPT+tJai5+XPMxm80HriuJVvwc
 Ia3exgG5Y4QV2QXbLDaem/KhXWoeCHk7Y4nRz0XviRJpUJd/g9QnzODtv9GCzIXD5RCL
 VwnHpW50ax8qp3gYsUQsv7SmZp0YvEmVjuAnf7cK9n/5zVy3X1v9ZgPinyvunGAfps5n
 ZfUEGX3inlpYQLX9+C82SKrw3Ecnw5bZD3Rq2D6Tltja9w1xg3b70eCtiMdCBoAA9/9L
 +S5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEFPWgEgfHNoTCJDV523YkHCsH5Wf82GapwYFqoiv0EdCwhhBfFOzfcD6iQ6Mdjt0DxcOvHO/Ddnjo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF2pA0mQ37mazSFTU0CcuBJ3vcmEnjkgtrh5Wgw57PCa3MBS89O
 SG0DunEs2FJkkwdzgojy9q+6JBzIznMgUrd3JEMvgzKwkqQ9pEzuGdRL
X-Gm-Gg: AZFdTZcKDbwI8bqEWf6SAfzbzZJVg97ja1klMepJj1146zjCuhKMkISlE4UhFz2stVo
 OclyaYWD6C9D7RIc9xthHOFTUb3RK9Gtq2wqRvW333/eykSVXu1q37Hz+O1oeyKZ/MsroXyYX0U
 k5xxuFXqkwC0ZngVr9io8HFnMYmPg4jGXTXxtWm29inu/8jSmasmSWCmZjK/94BxjzOUmLUnijN
 tj+IXXQCcc/m+Be2+2aUo1QbKEMUMAhdCQ0SRlFve8zVhEpMg7/Q0iR8NfeSW07X7VMD9L/DRVr
 9JOl/iQD2sQ/zS79pu9CW2qjFtvNQL+MXMBsAA7ehDpRXpzI42jH3msHcLp6X/MmaXoZx0hUrPG
 iTowpQBNYlDz1EgX4aHhT5A1v6DXoADCrBF19Uti2DYiNUdymqM/21GNynmbiPOQ5sZOC2CPvFP
 kFtUiwg4z0sz82wql2dBoGVkcQyV3U77clKnJ+E17TdxtQZ3RRepux6PmxjhmU/lY4jYqVNtnxH
 mLCJztm1Q42x1TiJqN+gFvi0cvGd2MMaX/OngjzXZ6+ALR9+/thYkWXlnGuAn/CqwKkuEJVC1RB
 m3doEAt8eaO1w8tMeQKRymlZ5ANfWfcg70DajBjTYIW6LpRKHDlxqFmPSqb+F3rXwMKFM1sACze
 GSUFsQDdLY4r7fIqnspb7
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id
 5a478bee46e88-38ad4a6ed1dmr4366202eec.6.1797957708437; 
 Tue, 22 Dec 2026 08:41:48 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3652besm36323651eec.19.2026.12.22.08.41.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:41:47 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Heiko Stuebner <heiko@sntech.de>, Oded Gabbay <ogabbay@kernel.org>,
 Joerg Roedel <joro@8bytes.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Simon Xue <xxm@rock-chips.com>, Jiaxing Hu <gahing@gahingwoo.com>,
 Sidong Yang <sidong.yang@furiosa.ai>
Subject: Re: [PATCH v13 00/08] RK3568 NPU support for the rocket accelerator
 (driver series)
Date: Tue, 22 Dec 2026 16:41:25 +0000
Message-ID: <20261222164127.127623-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 02:44:25PM +0100, Midgy BALON wrote:
> v13 of the RK3568 NPU support for the mainline rocket accelerator.
>
> This series contains ONLY driver code (drivers/accel/rocket +
> drivers/iommu); drivers do not depend on DTS.

Hi Midgy,

I tried 01-07 on RK3588 (YourLand CodeBook), as for v8 and v9: rocket.ko
built from v7.4-rc6's drivers/accel/rocket with the patches applied, as
a module for my CodeBook kernel (rc6 plus board patches). The whole set
applies cleanly and builds with W=1 without warnings. Two problems:

1. Bisect: as sashiko noted on 03, 03 doesn't build on its own; its
   rocket_postclose() hunk takes rdev->reset_lock, which comes with 04:

   rocket_drv.c:140:34: error: 'struct rocket_device' has no member named 'reset_lock'

   With 01-04, modpost stops on rocket_core_detach_vm(), defined in 05:

   ERROR: modpost: rocket.ko: symbol 'rocket_core_detach_vm' undefined!

2. With 01-07 the NPU interrupts get disabled 2-4 s after the module
   is loaded, at the first jobs:

   irq 106: nobody cared (try booting with the "irqpoll" option)
   ...
   handlers:
   [<...>] rk_iommu_irq
   [<...>] rocket_job_irq_handler [rocket] threaded [<...>] rocket_job_irq_handler_thread [rocket]
   Disabling IRQ #106

   and the same for 107 (core 1) about 5 s later. After that jobs
   complete very slowly, with the odd "NPU job timed out":
   mobilenet_v1_1.0_224_quant with Mesa 26.3.2 Teflon takes 4.47 s per
   inference instead of 13.4 ms (results still right), and four of six
   tests from rknpu2_matmul_open (a userspace matmul library on the
   rocket UAPI) fail. It happened on both loads of the module. On the
   second, about 15 minutes later, jobs timed out back to back, then:

   rk_iommu fdab9000.iommu: FORCE_RESET command timed out
   WARNING: drivers/iommu/iommu.c:157 at __iommu_group_set_core_domain+0x34/0x44
    iommu_detach_group+0x24/0x40
    rocket_core_detach_vm+0x78/0xec [rocket]
    rocket_reset.part.0+0xf4/0x148 [rocket]
    rocket_job_timedout+0xac/0xb0 [rocket]

   (the WARN 04's message describes), the nputop domain failed to go
   idle, and the kernel panicked on an SError (in drm_sched_run_job_work
   on the fdac0000.npu workqueue). rc6's rocket.ko, loaded before and
   between the two, ran the same tests cleanly on the same boot.

   Here each NPU interrupt is level-triggered and shared with the NPU's
   IOMMU, and the IRQ is requested IRQF_SHARED without IRQF_ONESHOT.
   04 moves the mask write out of the hard handler into the thread
   (rocket_job_handle_irq()) and adds two early returns:

   > +	if (atomic_read(&core->reset.pending))
   > +		return IRQ_NONE;
   > +
   > +	if (!pm_runtime_active(core->dev))
   > +		return IRQ_NONE;
   ...
   > -	rocket_pc_writel(core, INTERRUPT_MASK, 0x0);
   > -
   >  	return IRQ_WAKE_THREAD;

   This looks like what sashiko's Critical on 04 describes (an IRQ storm
   with the mask moved to the thread). I haven't narrowed it down
   further.

Sidong's runtime PM fix in 05 works here: no core stayed active after
any of the tests, including the ones that failed.

Please drop my Tested-by from 05 for now: it was given on v8, and v13
as a whole doesn't survive these tests. I'll run the next version.

Thanks,
Weihong
