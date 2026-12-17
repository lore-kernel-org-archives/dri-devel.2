Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619D0606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIOer7ff
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36BD7112D65;
	Thu, 17 Dec 2026 08:04:29 +0000 (UTC)
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C94610E051
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:47:49 +0000 (UTC)
Received: by mail-dl1-f44.google.com with SMTP id
 a92af1059eb24-1b546061d58so655200c88.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797475669; x=1798080469; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
 b=aIOer7fflaY42L85PjoZIj35qz+EVVZxhJ1QqvddsT9MVJeg8miHl8m6AeL9a/kMtO
 sv8pWX5JoPjAwna2yE8tSw9JO5gh4z+8/MGfeZCNHysoEX32Vk1fL8ISnarvVNjIuGdr
 S9ytDcQnSYT9z4JyWzF0QYvTsQQF6AwdbTTMDwjqPYCkw5Qft8dWCw12C6B3fh+g5VC0
 LXbizXbJukqoiwTWNvwiUhF45n6i146TwOh1SgBKPSlt0dPhbl6xSVQNmF5Oa0KAg7L5
 d4JevN3I79UbgYA7xD27RdGeVpxui1ePp1L3l4fXKtNCU/QOGHBPrLkFCxeiBSh5ZI0R
 augw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797475669; x=1798080469;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
 b=OIUSE4AqGdujijwfghz6Eijow91yDgHFB1S/ULOLzytrzS5X6g6AuopHGe37hUjvtH
 ZiF6OXK1mMoz7nMe12tcxg+EsyLVJBCDRzBOVlwWjuJeQSUF5M7CXWAIIM5muEPNaHK0
 b8JlbCHVvY+fwQo0KTzAt2Vp3SLxvT/vdMZcDFnZhEPRwKdb77tCuzM1PFSAKytVIlNj
 0nFxcpn8ebhvBbuhpiNVbWsNtoXVgpRxDq7G/t8dmMdAZlurAFQf0IMM4XQpr74lfeqj
 Ffp2ifqan2ovxAlG3gv6InLxfb6ZsPKpm4gH+P8VcLpHjWa+ZGRrLTZCUsT144oNfX67
 ag6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFMjTouGIX8s6GD4AW+gQT3Wt72PE2U+xGuGmwMW491wdX4gBjoSXvFLK686jsCDOdEGwOpwpuRoo0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF08pXS0ZVWnEtStKM0lpmgdi76ZZ8GelbidWhYIw5m3LZJtw1j
 4eWY6+oS/SJQ11Qcu0rBaYVPdVB98S6sHeP77iqipiN2Kl6ts4jn446j
X-Gm-Gg: AZFdTZdqob+IO/SZ7YUuCU8/6J5fpfbRKB2hDlSvKCGXac5FPxjG1XetIBl8R7WLHmf
 QsyEOO5GWsTxRipsRHk1ShuZQtmu0Gy40rFd6gh6eITZ78hHewf9CoD61BYjWeRDsQ84/vHb6bD
 oSRqPCt0ykWGzPBJobrQZC/xoU3kMSzS6osAWoVnXcRmuqMmqeMl+tXleoVspprjLxO8+3SKd76
 tSuDdlfKNQ0siyFWTGsQ/Cg4AcsNm1c8mnFBMTA3ZxjKbAaBac36sHFZDOMuICnb++8vBGbL2p3
 nJI7ZAzhC5nnDf1jqVO/jjvctDLjZ8ysblQYT4jzZLYpIbyNw6YPyB+Q2W0TUBM75PHAooSc83u
 o+ABs6dU/BFZ0UaDddVcSEyD+WdTbGQcmlhYM8tW9BFQHF7Uc3hAGc+phKoLnDY+vb5pv6EQkNT
 ReltDqJFO4vLGekRMUJzrEtKwdUiizjczcL5qJ8j5J+l7/fBgNt/U23JaEFCK/zC3S7HfHxX0Oq
 QqRSxHqcXGe5z/DGyRkcJPhKn11QljUUSxU74oeESY7aPMhLB0ZVYrx/aXTRxvuXwpemvUz1VfB
 KZMfhFnpRs0F/bxSBFNqssI5GHSx+R6N9NIZphvzcvJrwQlp7atBH2jmMJcWS+vjCGTHIq7qArG
 HfqTL+1BIO/CmGBCvWhimvoQOilvH7givrWShT/TwpA==
X-Received: by 2002:a05:701a:698c:10b0:1b7:7637:2500 with SMTP id
 a92af1059eb24-1bc0acc38a1mr361487c88.13.1797475668649; 
 Wed, 16 Dec 2026 18:47:48 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm14812212c88.2.2026.12.16.18.47.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:47:48 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>
Subject: Re: [PATCH v8 09/13] accel: rocket: Keep the IOMMU domain attached
 across jobs
Date: Thu, 17 Dec 2026 02:47:35 +0000
Message-ID: <20261217024736.2227605-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217001735.3242899-10-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-10-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 01:17:31AM +0100, Midgy BALON wrote:
> Re-attaching the IOMMU domain on every job toggles the rk_iommu
> stall/reset handshake on an idle NPU MMU, which is slow and noisy, so
> attach the job's domain only when it differs from the one already
> attached, and keep it attached across jobs.

I tried the driver part (05-12) on RK3588, a YourLand CodeBook:
rocket.ko built from v7.4-rc6's drivers/accel/rocket, with and without
05-12 (they apply cleanly there), as modules for my CodeBook kernel
(rc6 plus board patches; drivers/iommu as in rc6), swapped between
runs. No DVFS, so the NPU at its default clock. Teflon, per-round
medians of two alternating rounds:

                                    rc6            rc6 + 05-12
  MobileNet v1, Mesa 26.3.2         13.53/13.56    12.79/12.69 ms
    (29 jobs, 200 runs)
  MobileNet v1, Mesa MR !47275       9.79/9.80      9.78/9.76 ms
    (1 job, 200 runs)
  SSDLite MobileDet, Mesa 26.3.2    40.8/40.3      37.1/37.6 ms
    (30 runs)

Same results with both (top-1 and detection count). 20 open/close
cycles clean, no new kernel messages, and my out-of-tree
rknpu2_matmul_open tests pass.

An ftrace of MobileNet with Mesa 26.3.2: the submit-to-done time not
spent on the NPU, IRQ threads or job hand-offs goes from 0.82 ms per
inference to 0.09 ms, about 25 us per job, which fits the attach this
patch skips. With MR !47275 (one job per inference) there's nothing
left to save.

Tag on 09 only, the patch I measured; 05-08 and 12 ran with it as
prerequisites, on their normal paths. Not covered: the timeout/reset
path of 08 (no job timed out), the error return of 12 (no job failed),
and the RK3568 parts. I haven't checked sashiko's points on this patch,
including the Critical one about the continue in scoped_guard; nothing
in these runs showed a fault, but I can't say whether they reached that
path.

This mail was drafted with Claude Code from my logs and checked by me;
the numbers are from my board.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588

Thanks,
Weihong
