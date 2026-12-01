Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C16606A32C
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjxwwBLY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9922A10E27B;
	Tue,  1 Dec 2026 12:45:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D374910E982
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 12:45:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A4E7B42D87;
 Tue,  1 Dec 2026 12:45:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C311F00931;
 Tue,  1 Dec 2026 12:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796129152;
 bh=rkiBvn9ypFuUFKOQgASU9ci+tR4BzyTLSRunUmn9Fwk=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=OjxwwBLY6ot2oKEOR9VH8DaUN+pCzj/0ykPRQUD5cr7c36m9mLjWLi9pfhdhMbv9S
 DYGag0Ic8hvQ6LdpHiJdVqnesmJX2bPTXdZHQsz6vrySC48ACumnRE/N2tqa30O9wk
 u+/w++QIKqdV0dj+KEQd2cCuhFTQiwpl9vhI/PjArcsCNfXn0D2nEkfj4AmBYB6PU0
 dg5YV0NjJJWRa32H6KT/Kbk5L1jFVuKU8euRRmspH9/ghPqahSA+7kU/RqBherW6cr
 TW+GeI0Cho+lyKWHOmOKdcaq1i0OipTPtOSEPfjYKSuI6xRRsthwgcFJVJwlX+CyiO
 uoRCN8NhwJGmA==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Daniel Jeong <gshark.jeong@gmail.com>, Daniel Thompson <danielt@kernel.org>, 
 David Heidelberg <david@ixit.cz>, dri-devel@lists.freedesktop.org, 
 Helge Deller <deller@gmx.de>, Jingoo Han <jingoohan1@gmail.com>, 
 Jin Park <jinyoungp@nvidia.com>, Kiran Gunda <quic_kgunda@quicinc.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 LDD MLP <ldd-mlp@list.ti.com>, linux-arm-msm@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, Samuel Ortiz <sameo@linux.intel.com>, 
 Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>
In-Reply-To: <20261104183935.1214630-1-lee@kernel.org>
References: <20261104183935.1214630-1-lee@kernel.org>
Subject: Re: [PATCH 0/6] backlight: Fix Critical and High issues reported
 by Sashiko
Message-Id: <179612914737.39566.10206665198013677362.b4-ty@b4>
Date: Tue, 01 Dec 2026 12:45:47 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 04 Nov 2026 18:39:01 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series resolves the open Critical and High severity bug reports
> identified by the Sashiko AI analysis tool (https://sashiko.dev) across
> the Backlight subsystem:
> 
>   1. lm3630a_bl: Prevent a NULL pointer dereference in lm3630a_pwm_ctrl()
>      when PWM mode is enabled by requesting the PWM device before
>      registering the backlight device.
>   2. aat2870_bl: Prevent a NULL pointer dereference on platform_get_drvdata()
>      during devm_backlight_device_register() by populating driver data and
>      scaling the initial brightness beforehand.
>   3. qcom-wled: Cancel wled->ovp_work on probe failure via
>      devm_delayed_work_autocancel() so a scheduled OVP work item cannot
>      fire after devm_kzalloc() frees struct wled.
>   4. qcom-wled: Manage wled->lock via devm_mutex_init() and remove
>      wled_remove() so devres unwinds the backlight device, threaded IRQs,
>      delayed work, and mutex in strict reverse registration order without
>      calling disable_irq() on unconfigured negative or zero IRQ numbers.
>   5. qcom-wled: Guard against calling a NULL
>      wled->wled_auto_detection_required() callback on WLED3 hardware when
>      an OVP fault interrupt fires.
>   6. qcom-wled: Avoid an AB-BA deadlock between wled->lock and the
>      threaded OVP IRQ handler by using disable_irq_nosync() in
>      wled_module_enable() and verifying under wled->lock that the module
>      remains enabled before running wled_auto_string_detection().
> 
> [...]

Applied, thanks!

[1/6] backlight: lm3630a: Request PWM device before registering backlight
      https://git.kernel.org/lee/backlight/c/f31b0837556b
[2/6] backlight: aat2870: Initialise driver data before registering backlight
      https://git.kernel.org/lee/backlight/c/92253b8e7ef7
[3/6] backlight: qcom-wled: Cancel delayed work on probe failure
      https://git.kernel.org/lee/backlight/c/a8a270c1d0a9
[4/6] backlight: qcom-wled: Manage teardown via devres and remove wled_remove()
      https://git.kernel.org/lee/backlight/c/61452c274da0
[5/6] backlight: qcom-wled: Check for auto-detection callback in wled_ovp_irq_handler()
      https://git.kernel.org/lee/backlight/c/d59e610662b0
[6/6] backlight: qcom-wled: Avoid AB-BA deadlock in wled_module_enable()
      https://git.kernel.org/lee/backlight/c/01d9ef166490

--
Lee Jones [李琼斯]

