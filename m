Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B98606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lm11pVM3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52F5D10F867;
	Mon, 14 Dec 2026 17:23:41 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D4BB10E356
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:31:58 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-38699cf08dfso4977731eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251517; x=1797856317; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
 b=Lm11pVM3S3//d4eId9VFHl9v/+wpvZc4AQwKKEIhkBtK9132BZyMzHX9zP1IBzU22j
 p7Wet3/rcMNnneusB9LJ+rbbMjgQGT+m9Bh0Xu/S/skk3KEj3fQ9zyxA8e2inxFG+UEQ
 Eg0+TcE8nBdmFwJeaP+AnhEUazjskLMu4Xt1bL2jOpov8z0jGJu1GC0YwfD/0HRHGNKP
 wO7VbcMO/g+MLON+lfCoKG7zlH5NCsbpRKmP+i14ghl47ecWOSOL2IAnCqFkfewMmZVe
 KsK1rAzlid/m0kbe1BFjbBJasONJTvxR/863r0KvuOkEl00OaHBlNM0zY2zjmPstM5Ks
 p7PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251517; x=1797856317;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZYLDCZ/AEzSzHNfuXD6WcGTpsci6O0yCQNzkmT+dIJ0=;
 b=okrTq6OE3FKOZZBP/7zgL4pcyxNBXWgtxRZWBMsV9A6AM6OWhAeL22fXSfSzKeNsf/
 vDLbvP/3sFfGZ5MZenZcqjnRI/G4+V6UQATJ+IltxHAgq384NKYH7arO2zj5C3NAQyWQ
 eL6+SKtyOzn0zS0mBGd8abJPEXR/grZkeawasWCFh5CXto5iZGdV/+DzutWRZbWMXObY
 DErFYyLsH4BX5qr1+fvGUq583hPf6rjGNnNNaccZm2z+sjfQPrZ2WvXVdp1kwHqJJKXp
 pD53pzW9/jIgGHRwxqsXJkCf93uliPAy6pk3k4uO8POeVR6+iTH8v1ZH51E8jIuwuCOr
 oO5w==
X-Forwarded-Encrypted: i=1;
 AL+hErFELtclc/5OwQkTSdVvfoAAIF5tMKqHGRTQLjI3M1PJuo1rdKX/FSwHO2MvUG5TPdbMoPYXfMw2jBM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+bXrbUoziNvyPANz/C2RTrXBD9IX3JFPt9MePLB82102LciPrn
 BQAyOv0fP4449p5l+KAyp/kUbxfaTGhEcO+akrOX8exX2NouRRbBraIf
X-Gm-Gg: AZFdTZcv0zYFBde8h6LqIPxBu3edSgY9+KIh5miZlnoLPRMi1x8D4ikVy0ZoNfsckat
 Xo4ZbMt5/vjUlSemuSFXa8aGwjrSmGmGtgDGpOctAWcd73FFvOR5RINEG9nvn4Lm/L6R8aJtuNu
 mAmGEzM6/RtEviSdGJsxRgbYErv1gcQ6GI/VltJBe0ETzOJTd4f2kfvNWubSXhsDHRxnQZI/o8y
 yLW2yDLvQycj8XM6HYujN6PvWoV8FjraqkpfdKJHUCJHYiFX9eGCGO2AWZJt5n2o5LNZn7fo5qy
 YaZDIL94BJnigjzwrXcvcveef6bzseguBSTgcLiS/EsNwIpaNHfVWLSTt+7jcmSamBiNxthHAPt
 1F5LQcyY+trRGQ7+WZMUN2jbOGaouWb20skgJOXZ7BM1IqXA0e9QzqSdSgcKJjVmFe+L89uTYMH
 OzuNKiHkLQlS9XQBhLbeA/7Knh29wXRyS26KiXyKRoGvg6MqkUf2LoMT4ar/RskkL73koUF6iB4
 BDBYsx1se90K26AhNVrNFoHHRQ+XoQNPNWDLQEYETSZhmo/bTa078AY+ZvM5EeywqY3v3Ir5L04
 PFXmgYHEblN+YpQjReYRYkF6zRclc0nr6FsbAmZbSZcVmL3iFLIbyv90SZKIclFExWTxUAUcDXY
 NghmNwHt6LKjocs7xE+M7
X-Received: by 2002:a05:7300:5b83:b0:386:fbc1:95ca with SMTP id
 5a478bee46e88-389fc97a7c4mr7794722eec.33.1797251517345; 
 Mon, 14 Dec 2026 04:31:57 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:31:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 0/7] accel/rocket: Fix teardown with a job on the NPU
Date: Mon, 14 Dec 2026 12:31:21 +0000
Message-ID: <20261214123125.1896111-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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

Hi Arun,

I ran v4 on an RK3588 laptop (YourLand CodeBook), v7.4-rc6 with all
seven patches, rocket as a module, NPU at 200 MHz, MobileNetV1 through
Teflon. Patch 7 needed one line by hand: 7.4-rc6 allocates rdev->cores
with devm_kzalloc_objs(), which I replaced with your drmm_kcalloc().
No KASAN. Each client alternates two pictures and checks every output,
so a job that never ran shows up.

SIGKILL during inference, counts from dmesg:

                 kills  job timeouts  IOMMU stall/paging  iommu.c:157
  v7.4-rc6        10        8             25 / 16              7
  with v4         40        0              0 / 0               0

Clean too: unbinding core 1 mid-inference with one client, and clients
opening while core 1 binds.

Unbinding core 1 while three clients have jobs queued is not safe yet:

- Wrong results with nothing in dmesg: one inference returned the other
  picture's output after 3.2 ms (a job that never ran; 11.7 ms is the
  floor at 200 MHz), another returned class 802 instead of 653.
- After that round's rebind, brcmfmac started reporting SDIO errors
  (-110). At the next unbind the SoC wedged:

    rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'npu1', val=0
    mmc0: cqhci: timeout for tag 0, qcnt 27
    mmc0: Reset 0x4 never completed.
    mmc0: cache flush error -110

  and the eMMC never came back.
- On an earlier boot (NPU rail at 700 mV, left there by another
  driver), the same case panicked:

    rk_iommu fdaca000.iommu: FORCE_RESET command timed out
    WARNING: drivers/iommu/iommu.c:157 at __iommu_group_set_core_domain+0x34/0x44
    Workqueue: rocket-reset-1 rocket_reset_work [rocket]
     iommu_detach_group+0x24/0x40
     rocket_reset.part.0+0xb0/0xf0 [rocket]
    rockchip-pm-domain fd8d8000.power-management:power-controller: failed to set idle on domain 'npu1', val=0
    SError Interrupt on CPU4, code 0x00000000be000011 -- SError
    pc : readl+0xc/0x20 [rocket]
    lr : rocket_core_init+0x1e0/0x360 [rocket]
     rocket_probe+0xf8/0x1e8 [rocket]
     bind_store+0x7c/0xd0
    Kernel panic - not syncing: Asynchronous SError Interrupt

Both times npu1 failed to idle as it powered off, and the rebind (or
another bus) paid for it; in the panic, the reset at unbind had first
failed to reset core 1's IOMMU.
I stopped there, as it takes the board's root disk with it; I didn't
run the same case without the series, or narrow it to 5 or 7.

Tested-by tags for 1 and 2 in replies to them.

Thanks,
Weihong
