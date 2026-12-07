Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0197E606A326
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sb+kPtAh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5730810E576;
	Mon,  7 Dec 2026 14:19:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF47310E576
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 14:19:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4E55362167;
 Mon,  7 Dec 2026 14:19:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D349A1F0093B;
 Mon,  7 Dec 2026 14:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796653173;
 bh=0FWrIpCPNldd8UmdE4QDS3t3t1+Z7c4zHo+DWsw9fTQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Sb+kPtAhS51LqwLzzJ4/8MHKJhR5wHv4+n2473UdpaYX1bbm7NCpnsCqv2LCnQkNn
 IMdnHOVHXMVqSet8iJDaBImeAuDtLLBt84fbIczzd8MvZlxVtFshNQDJQ6hWT9U2s6
 QrHWUBfMHI1mnoHlTnVNqOOfgzotFpyqoTSIzRWKCrOaT8kj8thYTOcTzVjW0dOlPz
 Fe3hTgRgTW5BxiEH2U22EsXORW3W+ys8BTt4kAgpdRx/nhutQfSn7wGw8xH9z7QcUu
 NA5Jujt4H/zXJm2NCYo5qx81kd9WY2fGaMiGQ5qDtrKsG7IJx+23h8VP2r+EzyDUyR
 J0bZUTImVDNhw==
Message-ID: <sashiko-outbox-254226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/tyr: stop polling AS slots after a command timeout
To: "Shengqiang Zeng" <poilandgginchi@gmail.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com>
References: <20261207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:19:32 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/tyr: as_enable() and as_start_update() write MMIO regs on
  faulted AS slots
- [Medium] drm/tyr: as_wait_ready() latches as_fault without rechecking
  STATUS
--

commit 146018fd41c5eb4783e8b9f376aaf7b66b39c92e
Author: Shengqiang Zeng <poilandgginchi@gmail.com>

drm/tyr: stop polling AS slots after a command timeout

This commit records AS slots whose readiness poll times out in a new
as_fault bitmask on AddressSpaceManager and returns EIO on subsequent
waits for those slots.

> diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/t=
yr/mmu/address_space.rs
> index 76e3d2df6afd4..9697298180126 100644
> --- a/drivers/gpu/drm/tyr/mmu/address_space.rs
> +++ b/drivers/gpu/drm/tyr/mmu/address_space.rs

[ ... ]

> @@ -215,16 +219,28 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
>      /// Waits for an AS slot to become ready (not active).
>      ///
>      /// Returns an error if polling times out after 10ms or if register =
access fails.
> -    fn as_wait_ready(&self, as_nr: usize) -> Result {
> +    /// After a timeout, further waits on this slot return [`EIO`].
> +    fn as_wait_ready(&mut self, as_nr: usize) -> Result {
> +        self.validate_as_slot(as_nr)?;
> +        if self.as_fault & (1 << as_nr) !=3D 0 {
> +            return Err(EIO);
> +        }

[Severity: Medium]
Does checking as_fault only in as_wait_ready() leave MMIO parameter
writes unguarded in as_enable() and as_start_update()?

as_enable() writes TRANSTAB, TRANSCFG, and MEMATTR, and as_start_update()
writes LOCKADDR before calling as_send_cmd_and_wait().  After a timeout
in Vm::kill() -> deactivate(), the seat stays active and unmap_range()
overwrites LOCKADDR on the faulted slot before failing with EIO.

Mutating parameter registers on a slot whose prior command left
STATUS.active_ext() set can corrupt an in-flight slow command.  Checking
as_fault in as_enable() and as_start_update() before writing those
registers would avoid modifying MMIO state on a faulted slot.

>          let io =3D &*self.iomem;
>          let op =3D || {
>              let status_reg =3D STATUS::try_at(as_nr).ok_or(EINVAL)?;
>              Ok(io.read(status_reg))
>          };
>          let cond =3D |status: &STATUS| -> bool { !status.active_ext() };
> -        poll::read_poll_timeout(op, cond, Delta::from_micros(50), Delta:=
:from_millis(10))?;
> +        let result =3D
> +            poll::read_poll_timeout(op, cond, Delta::from_micros(50), De=
lta::from_millis(10));
> =20
> -        Ok(())
> +        if matches!(result, Err(ETIMEDOUT)) {
> +            self.as_fault |=3D 1 << as_nr;
> +            dev_err!(self.dev, "AS {} command timed out", as_nr);
> +        }
> +
> +        result.map(|_| ())

[Severity: Medium]
Can a single transient 10 ms timeout permanently disable a healthy AS
slot here?

as_wait_ready() runs in preemptible context with a 10 ms timeout
(panthor uses 100 ms), and poll::read_poll_timeout() does not re-read
STATUS after a timeout check.  Preemption over 10 ms or a slow flush can
latch as_fault even after hardware clears active_ext().

Because later waits return EIO without reading STATUS again,
Firmware::drop() -> Vm::kill() -> deactivate() cannot run as_disable(),
SlotManager::evict_slot() keeps the seat active and pins Arc<VmAsData>,
and subsequent unmap_range() calls fail with EIO.

Performing a single non-blocking STATUS read when as_fault is set,
returning EIO if active_ext() is still true or clearing the fault bit
otherwise, would avoid repeated 10 ms waits on stuck slots without
permanently disabling recovered ones.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-emailbox-r=
eview-0008-v1-1-2c9eff3e39ca@gmail.com?part=3D1
