Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D604606A334
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=KRWCKATX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79F7410F8B3;
	Mon, 14 Dec 2026 17:24:51 +0000 (UTC)
Received: from mail-106110.protonmail.ch (mail-106110.protonmail.ch
 [79.135.106.110])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EB1310E7CB
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
 s=protonmail2; t=1797197695; x=1797456895;
 bh=CiVEdTT4P/KSKuraWLlYIW2eNyk7HdXk4icLs0y+diE=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=KRWCKATX0znDI+SmIz5Xw3JkjDMf2FKgvV7D/Z0LsUhq5ma0SNtGFvo8nSQI0I9bc
 m4NcWAp8iqj1rn2pWr/KIaZQNRpmkM1UeaP0MN4WkFeSdpWDF1hBToHrVyh3OLuz68
 BGqGXC2bvnYO3VF6NEomcek61WpVWNSwqiBjWJ4OUEcriGZz/vXqzP5RmCiShH7x19
 KIIr6RMglWLal2KsYBwk9Nu2ba51PT6Rtt+pFgAXuqoQkKYu+1T0rUPU5s+azA5lXa
 HffwCFZJNSiC2WY06CfK64yPvS/T0PrMplImrqh05Cl/H3mNroXS2lZst3oQTb4aGG
 pwrcuem7y5LfQ==
Date: Sun, 13 Dec 2026 21:34:51 +0000
To: Lizhi Hou <lizhi.hou@amd.com>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Min Ma <mamin506@gmail.com>, Scott Boudreaux <scott@elyanlabs.ai>,
 Oded Gabbay <ogabbay@kernel.org>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] accel/amdxdna: Phoenix NPU unusable after a TDR,
 and unbinding it then deadlocks on dev_lock
Message-ID: <20261213-amdxdna-drm-misc-next-retest-7f4c91a2@empyreal.works>
In-Reply-To: <de5658ab-a8e4-5ef3-26a0-b7e56058f785@amd.com>
References: <20261125-amdxdna-tdr-dev-lock-report-3b8e51c2@empyreal.works>
 <de5658ab-a8e4-5ef3-26a0-b7e56058f785@amd.com>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: 4731ed68cde94b1104b9a45c2adb2eb8221018c5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:37:35AM -0800, Lizhi Hou wrote:
> We tried to resolve the similar issue on Phoenix recently. The fixes
> were merged to drm-misc-next (Not in upstream linux yet).
>
> Could you get the latest drm-misc-next and see if it works?

Hi Lizhi,

I tested unmodified drivers/accel/amdxdna from drm-misc-next at
a7adef83e9f8 (driver 1.0.0, including a8aa0954a2f7, 42d1787a575d,
fac7a5f16230, 8e2afcd2b579 and 41b5458595c6) on the same Ryzen 7 PRO
7840U (1022:1502 at 0000:65:00.1, Linux 7.4.0-rc3, firmware
amdnpu/1502_00/npu_7.sbin version 1.5.5.391, XRT 2.27.0,
tdr_timeout_ms=3D2000).

Whether the NPU recovers depends on where in the transaction the shim
DMA stalls:

- If shim S2MM_0 is armed on an empty stream FIFO (1 to 5 BDs pushed to
  S2MM_0_START_QUEUE 0x1d204: 1 active plus up to 4 in the 4-deep start
  queue) and the transaction reaches XAIE_IO_CUSTOM_OP_TCT (0x80), 4 out
  of 4 forced TDRs recovered cleanly. Each returned ERT_CMD_STATE_TIMEOUT
  after ~2.05 s, logged only "aie2_tdr_detect: TDR timeout detected",
  runtime-suspended and resumed without SMU errors, and subsequent jobs
  passed.

- If the transaction pushes more than 5 BDs onto S2MM_0_START_QUEUE
  (0x1d204) while S2MM_0 is waiting on an empty stream FIFO (with
  XAIE_IO_MASKPOLL 0x04 polling S2MM_0_STATUS 0x1d220 mask 0x400000
  before each push past 4, which was the bug in my test stream from the
  original report), pushes 0..4 fill the active channel and the 4-deep
  queue without setting Task_Queue_Overflow (0x400000), and the 6th push
  stalls mid-transaction before reaching TCT.

  In that case fac7a5f16230 now aborts queued jobs on that hwctx with
  ERT_CMD_STATE_ABORT, while MSG_OP_DESTROY_CONTEXT still times out
  after 5 s and leaves the NPU wedged on SMU power-off until reboot:

  [214455.979367] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_tdr_detect: TDR =
timeout detected
  [214461.291307] amdxdna 0000:65:00.1: [drm] *ERROR* xdna_send_msg_wait: W=
ait for completion timeout
  [214461.291515] amdxdna 0000:65:00.1: [drm] aie2_destroy_context_req: Des=
troy context failed, ret -62
  [214461.291586] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_hwctx_restart: C=
reate hwctx failed, ret -19
  [214467.541822] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_set_runtime_cfg:=
 Failed to set runtime config, ret -19
  [214467.541833] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_runtime_cfg: Set=
 type 1 value 1 failed
  [214467.541836] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_suspend_fw: Fail=
ed to suspend fw, ret -19
  [214467.541838] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_mgmt_fw_fini: Su=
spend_fw failed
  [214467.611442] amdxdna 0000:65:00.1: [drm] *ERROR* smu cmd 4 failed, 0xf=
f
  [214467.611456] amdxdna 0000:65:00.1: [drm] *ERROR* Power off failed, ret=
 -22
  [214468.028519] amdxdna 0000:65:00.1: [drm] *ERROR* smu cmd 4 failed, 0xf=
f
  [214468.028528] amdxdna 0000:65:00.1: [drm] *ERROR* Access power failed, =
ret -22
  [214468.028530] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_hw_start: failed=
 to init smu, ret -22
  [214468.028611] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_hw_resume: Start=
 hardware failed, -22
  [214468.028622] amdxdna 0000:65:00.1: [drm] *ERROR* amdxdna_pm_resume_get=
: Resume failed: -22

I avoided modprobe -r in that wedged state since amdxdna_remove() still
holds dev_lock across pm_runtime_forbid(), and a normal reboot recovered
the NPU cleanly.

Thanks,
Andrei

