Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89A2606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHO6vSAl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4350310ED71;
	Sat,  2 Jan 2027 13:35:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3093110E402
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 13:35:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 55844609E2;
 Sat,  2 Jan 2027 13:35:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9151F000CA;
 Sat,  2 Jan 2027 13:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798896901;
 bh=xAuK5B2EcpPMPVw6JURgp7g7ePQ11Hzz1WJkfYkQ00M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hHO6vSAlq9HanpT4uiWbpHH1xnZv1GEXyi2iIzixSFX+eojqe58fj/2zUbG1n/U5j
 EwPHsoWXsapxUC6qh6bb7k2WBED+5cM3j9+VLZCXxJv1uButROZmGVMsxtrcHmgqfU
 iZp6L1kMup5pX1TPiS3afng7d1hxWj50FbLJUeH0mFtHVDSpywce+srJxgxuWtzQWD
 zEQRG/2gVksrNJ8GL8rFV/WodGIlnUNOfUknnS9ceDJKwymDQxruWs2kZ+kkI7vlvq
 9u4C29ZS0IXt21RLWeVP3aftVEhFNVnu9Igb9Y1B4xJjgo0UeZ66isB+L+k6UloNwj
 bE0FAJO2Gu8MQ==
Message-ID: <sashiko-outbox-295463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/imagination: Fix deadlock between runtime suspend
 and FW requests
To: "Leonard Widler" <leow149@lucidmail.xyz>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270102132214.3441226-1-leow149@lucidmail.xyz>
References: <20270102132214.3441226-1-leow149@lucidmail.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 13:35:00 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/imagination: KCCB reply and MTS kick in IRQ thread after
  FW POW_OFF_REQ
- [Low] drm/imagination: Fixes tag cites 74ef7844dd8c instead of
  2d7f05cddf4c
--

commit a538c92d84335800a25fdfce1e056dc71c313338
Author: Leonard Widler <leow149@lucidmail.xyz>

> drm/imagination: Fix deadlock between runtime suspend and FW requests
>
> A runtime suspend disables the IRQ and waits for the threaded handler to
> finish. If that handler is processing a free list grow or reconstruction
> request at this point, it takes a power reference to send the reply, and
> waits for the suspend to finish. Neither of them gets any further, and all
> later users of the GPU hang too:
>
>   pvr_power_device_suspend        pvr_device_irq_thread_handler
>     pvr_power_fw_disable            pvr_fwccb_process
>       disable_irq                     pvr_free_list_process_reconstruct_r=
eq
>         __synchronize_irq               pvr_kccb_send_cmd
>                                           pm_runtime_resume_and_get
>
> The handler doesn't need the reference, as the GPU stays powered until it
> is done. Send the replies without one. The other caller of
> pvr_fwccb_process(), the release of a free list, can run while the GPU is
> suspended, so take the reference there.
>
> Fixes: 74ef7844dd8c ("drm/imagination: Disable interrupts before suspendi=
ng the GPU")
> Cc: stable@vger.kernel.org
> Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>

[Severity: Low]
Should the Fixes tag point to 2d7f05cddf4c ("drm/imagination: Synchronize
interrupts before suspending the GPU") instead of 74ef7844dd8c
("drm/imagination: Disable interrupts before suspending the GPU")?

Commit 2d7f05cddf4c originally added synchronize_irq() to
pvr_power_fw_disable() during runtime suspend, which introduced this
deadlock.  Commit 74ef7844dd8c only replaced synchronize_irq() with
disable_irq() and was not tagged for stable, so stable trees carrying
2d7f05cddf4c without 74ef7844dd8c could miss this fix.

[ ... ]

> diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/dr=
m/imagination/pvr_free_list.c
> index 43b6829fe0869..377baab8b780b 100644
> --- a/drivers/gpu/drm/imagination/pvr_free_list.c
> +++ b/drivers/gpu/drm/imagination/pvr_free_list.c

[ ... ]

> @@ -391,7 +392,7 @@ void pvr_free_list_process_grow_req(struct pvr_device=
 *pvr_dev,
>  	resp->ready_pages =3D free_list->ready_pages;
>  	pvr_free_list_put(free_list);
> =20
> -	WARN_ON(pvr_kccb_send_cmd(pvr_dev, &resp_cmd, NULL));
> +	WARN_ON(pvr_kccb_send_cmd_powered(pvr_dev, &resp_cmd, NULL));
>  }

[Severity: Medium]
Can pvr_kccb_send_cmd_powered() here, and in
pvr_free_list_process_reconstruct_req(), queue a KCCB reply and kick MTS
after the firmware has already completed its power-off sequence?

In pvr_power_fw_disable(), runtime suspend sends pvr_power_request_idle()
and pvr_power_request_pwr_off() before calling disable_irq() to wait for
the threaded IRQ handler:

CPU0 (runtime suspend)              CPU1 (IRQ thread)
pvr_power_fw_disable()              pvr_device_irq_thread_handler()
  pvr_power_request_idle()            pvr_fwccb_process()
  pvr_power_request_pwr_off()           pvr_free_list_process_grow_req()
  disable_irq()                           pvr_kccb_send_cmd_powered()
    ... (waits for IRQ thread)              pvr_fw_mts_schedule()
                                              <-- after POW_OFF_REQ
  pvr_fw_stop()

SoC power and clocks stay on until disable_irq() returns, but firmware-level
power-off (ROGUE_FWIF_POW_OFF_REQ) has already finished.  Kicking
ROGUE_CR_MTS_SCHEDULE at this point can cause pvr_fw_stop() to time out
polling idle registers or assert ROGUE_CR_SOFT_RESET mid-command.

In addition, pvr_fw_start() on resume does not reinitialize the KCCB
control pointers.  An unconsumed reply left in the ring keeps
pvr_kccb_is_idle() false after resume, allowing pvr_watchdog_kccb_stalled()
to trigger a spurious hard reset.

The new comment on pvr_fwccb_process() also reflects this assumption, as
only host-side power, not firmware state, is preserved while disable_irq()
waits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102132214.3441=
226-1-leow149@lucidmail.xyz?part=3D1
