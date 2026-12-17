Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988AC606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuHedbMy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0609112DCB;
	Thu, 17 Dec 2026 08:06:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19BC4112DC7
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:06:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4C77760F97;
 Thu, 17 Dec 2026 08:06:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDC81F00936;
 Thu, 17 Dec 2026 08:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494791;
 bh=kt5yyteYlsEwWQN5bHZ49f5jULh2Gxm7xVP8yv330Ts=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nuHedbMyfaf/YlSriW9M1QugEE4T9pZumXzYfI50N5aNCYdk8zBu7uRTo01T2mGTg
 E23OQOtAw9LKcYeSW50jfGlWHDo25EHHSYEq6O/eR6bBgONHKRCme4MxcdgUJp3uaF
 77KAPsvr7TsPDowEOI10ueam61YH/KO1eizUm8EUtNvReU2T/QSXzpc6gf9dVhgpC0
 XNIew8hjBZGYABHLoW47Mjv7a67NvA9PsrhH10XIc+ZkvtP1wI1Jf6HT/8jKxlp6SA
 htIbYvqKHvBTLIO+/gaCkiNggtH2unu2ZLW6cTRzrrZgGbpA3bIknLibvGkTsUOeZJ
 4AFE8dtgPLrRA==
Message-ID: <sashiko-outbox-274749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/tyr: retain slot data when activation fails
To: "Shengqiang Zeng" <poilandgginchi@gmail.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261217-batch4-work-v1-1-43f61b22479e@gmail.com>
References: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
 <20261217-batch4-work-v1-1-43f61b22479e@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:06:30 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/tyr: Slot::Faulted drops IoPageTable before GPU reset on
  probe/unbind
--

commit 98e64d2498991a4721b80e7119dc319ee41457e7
Author: Shengqiang Zeng <poilandgginchi@gmail.com>

drm/tyr: retain slot data when activation fails

This commit adds a Slot::Faulted state to SlotManager so that when slot
activation fails, the slot data is retained until the slot manager is
destroyed and the slot is excluded from future allocations.  It also
updates the safety comment in VmAsData::as_config() to reflect this.

Link: https://lore.kernel.org/all/20261207-emailbox-review-0005-v1-1-e19c1d=
a33991@gmail.com/

> diff --git a/drivers/gpu/drm/tyr/slot.rs b/drivers/gpu/drm/tyr/slot.rs
> index d194ead53f710..1aa4d220b729f 100644
> --- a/drivers/gpu/drm/tyr/slot.rs
> +++ b/drivers/gpu/drm/tyr/slot.rs

[ ... ]

> @@ -235,7 +245,14 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_=
data: &T::SlotData) -> Resul
> =20
>      /// Activates a slot for the given seat.
>      fn activate_slot(&mut self, slot_idx: usize, slot_data: T::SlotData)=
 -> Result {
> -        self.manager.activate(slot_idx, &slot_data)?;
> +        if let Err(err) =3D self.manager.activate(slot_idx, &slot_data) {
> +            // The activation callback may have programmed hardware befo=
re failing.
> +            // Keep its resources alive and prevent reuse of the slot.
> +            self.slots[slot_idx] =3D Slot::Faulted {
> +                _slot_data: slot_data,
> +            };
> +            return Err(err);
> +        }
>          self.record_active_slot(slot_idx, slot_data);
>          Ok(())
>      }

[Severity: Medium]
Does storing slot_data in Slot::Faulted prevent the IoPageTable from being
freed while the GPU may still reference it?

The only current caller of Vm::activate() is Firmware::new(), called from
TyrPlatformDriver::probe().  If AddressSpaceManager::as_enable() writes
TRANSTAB and times out on MmuCommand::Update, activate_slot() moves the
Arc<VmAsData> into Slot::Faulted and returns the error.

probe() then unwinds and drops its local mmu first, before regulators and
clocks and without resetting the GPU or powering off L2.  Dropping mmu
destroys SlotManager and immediately runs IoPageTable::drop() ->
free_io_pgtable_ops() while hardware may still reference the page table.

This causes a DMA use-after-free and breaks the IoPageTable::ttbr() safety
contract claimed in VmAsData::as_config().  The same teardown order also
happens on unbind in TyrDrmRegistrationData, where fw drops the last
Arc<Mmu> before clks and regulators without a GPU reset.

Resetting or powering down the GPU before dropping Mmu on probe failure
and unbind would ensure hardware is idle before retained page tables are
freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-wor=
k-v1-0-43f61b22479e@gmail.com?part=3D1
