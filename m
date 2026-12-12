Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1907660A5BDD
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 18:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BanMY0uJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 300B410F01B;
	Sat, 12 Dec 2026 18:26:18 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2908610E1F8
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 18:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797099969;
 bh=a3+5C6HmRPK/U4Y0MhHcEhMx30eK0mF+NHTIuHQen1I=;
 h=From:Subject:Date:To:Cc:From;
 b=BanMY0uJj5qRniEWcZxjt6Hqnh2WuW6gw1lIpKfxlUxG76EUB40Ik6cyuzLYzA9HL
 AEu6ke2J5xIQRsfaOvq8oNg0elI16NGupwIyIDeoq/AfKxQLxRfaHHSAe2Uj0XrX3L
 pP+T4pd1a2gMPFdu/VolD6eEfYMd8WP6E9p+tBRnJ8owRDM41SMt6zFt1idg1kkGwH
 e8jQVzkoWyOq8dX8eNFxv6jbo9v68KwCd27x7OAj/JFqQ4laNxLf5p5T6iZ3Rty/xt
 +XmBL7uGo8djLHS/b8WZViK8TR6BtTUp8ncwWUM0nkX+DnUg0aj4Po3u9FVD+FAksb
 2BtWiSrmvdLAw==
Received: from jupiter.universe (unknown [100.64.1.62])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: sre)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 6B95417E0C5F;
 Sat, 12 Dec 2026 19:26:09 +0100 (CET)
Received: by jupiter.universe (Postfix, from userid 1000)
 id 1B61548002C; Sat, 12 Dec 2026 19:26:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: [PATCH v13 00/23] Synopsys DisplayPort Controller improvements for
 Rockchip platforms
Date: Sat, 12 Dec 2026 19:25:47 +0100
Message-Id: <20261212-synopsys-dw-dp-improvements-v13-0-0570a9844237@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XTS2rDMBAG4KsEr+uiGY1eXfUepQtZj8aQ2MYKb
 kPI3SsHik0RNlnOID4J/TO3KoWxDal6O9yqMUxtavsuF8BfDpU72u4r1K3PjQoZSsZR1Ona9UO
 6ptp/136o2/Mw9lM4h+6SauUtBqN9BO+rLAxjiO3Pg//4zPWxTZd+vD5um2Du/rly052gZrVgo
 MmARDTs3fWnk2360b66/lzN9oSLl49ue5g9r4KKsrFOqVjy+OJJwG2Pz56TECQXKJguebR4Cnf
 eR9mLLJKl4IMCLHli7dG2J7JniITDoBURlDz5hCezxwi8MRaMo1Dy1NrT257KXqMksWi1i1T8P
 73y+M7/6exZl+OwSiiNxXzN4mnGtz2TPQwykAQueDkPYGtwb6DZPDGaLErHGfeyKMIz4rwjzOf
 hE0xErnlRXJYEAHZChseWEHrunWi8p//i/X7/BeI8eOJBBAAA
X-Change-ID: 20260325-synopsys-dw-dp-improvements-7da2e98df1dd
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Alexey Charkov <alchark@flipper.net>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, kernel@collabora.com, 
 linux-arm-kernel@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Sashiko <sashiko-bot@kernel.org>, Igor Paunovic <royalnet026@gmail.com>, 
 Ricardo Pardini <ricardo@pardini.net>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Yury Smirnov <yurymonzon@gmail.com>, Andy Yan <andyshrk@163.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=23146;
 i=sebastian.reichel@collabora.com; h=from:subject:message-id;
 bh=a3+5C6HmRPK/U4Y0MhHcEhMx30eK0mF+NHTIuHQen1I=;
 b=owJ4nAFtApL9kA0DAAoB2O7X88g7+poByyZiAGsdkcBw2MLz86QQsKrD+dwxZA4ZGJyi3niNe
 oEhApbdqhXDv4kCMwQAAQoAHRYhBO9mDQdGP4tyanlUE9ju1/PIO/qaBQJrHZHAAAoJENju1/PI
 O/qazNQP/0VHbZRL5BPbK7E9dHgZY25BgetlcKT+gJzMh9tsfajFxsBm0ObGmEDLcQMV3K1cBRu
 sv0TluYG8BwmVw7jKbqCT+o5gz8mTQ6awMLUFKL2a3pdO+EbT/5TvPTnbiDYKcWIJGiWB0IgNiT
 3aFHoeiH8qSax//6AOyPI/KJslnz0VGjvDVg1Im6h3JihrZ9HK6QROgbUV1/qx6p7i1lFW0kAUO
 ls27xR8GP5uetk5/usyBUslZ+ogPVr3t6MEOJB/FIA//2hBpZ5Q0MQzNAHcAvr/8xpQlVPyABH6
 OBj2C9idvSABWrqSk7NROf/LukPaywnB2q4+YB/bspN3SENnMEBjLExh/qa1yEBrEtBVznv+Nbj
 qgJCV9yBUGrYenGFM1R8x2zrX8fWdEaIaVYSRw43Vff6Vzco1oJ6c8jCGEv9voQSK4e08VwRC3U
 Yi1mRkcOeamk2hfSNcsX5+D0+mR+tOL6aqznJ17yLNF+iBge8FBJzL1t2jhUpc39/TISpIfjVWc
 r9rbUA+Kh4nuuqZbf69EQjPuwNmudX+I24bW8No1KUKMEE4goo/tl3fIQsxpAGKOnRu+ejv7ZYm
 xy5ycYNAooBUAlVBwkgO3pqeanEbIu0iHxOsNjelcTv1Ha3K1HWHWxmVU/fqGIBadqXMGg7Jwmg
 YVC+wnBa+vruTcUi1IrksSg==
X-Developer-Key: i=sebastian.reichel@collabora.com; a=openpgp;
 fpr=EF660D07463F8B726A795413D8EED7F3C83BFA9A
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series updates the Synopsys Designware DisplayPort bridge
together with the only existing user: The Rockchip RK3576/RK3588:

 1. Follow-up bridges (PHY, USB-C connector)
    This is needed to get USB-C DP AltMode working; I've followed
    the Qualcomm driver as reference

 2. Runtime PM
    The initial driver has been upstreamed without RPM; add it to
    avoid wasting power when nothing is plugged

 3. Audio
    The initial driver has been upstreamed without audio support;
    this adds all missing bits for audio with single stream transport

There is a soft-dependency on these two USBDP series, which are needed
to get sensible USB-C DP AltMode on RK3588/RK3576:

 * https://lore.kernel.org/linux-phy/20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com/
   (queued to usb-testing, expected to land in v7.5)
 * https://lore.kernel.org/linux-phy/20261114-b4-rockchip-usbdp-cleanup-part3-v17-0-1af5f566408e@collabora.com/

For testing with pre-attached cable this patch is also relevant:

 * https://lore.kernel.org/all/20260821-drm-connector-oob-hotplug-cache-v1-1-e92e146fdc7b@collabora.com/

Boards using the DP controller for native DP connectors (or HDMI
bridges), currently directly link to the connector/hdmi bridge. These
are not affected by the USBDP changes and should keep working in any
case. The difference is, that with this series the DRM side is aware of
the link. I don't have any of those boards, so this code path is
untested. This becomes relevant for boards having on-board DP2HDMI
chips and exposing an HDMI connector as the port will be properly
named "card<number>-HDMI-A-<number>" when properly described.

I added a dedicated bridge callback for out-of-band hotplug events,
which is separate from the hotplug_notify. I have a feeling, that
there might be a better solution, but haven't found it. Please comment.

Heiko and Igor also reported some problems with VOP ACLK on 4K output.
I think fixing that independent and out of scope; the series is already
quite big.

Changes in v13:
- Link to v12: https://patch.msgid.link/20261114-synopsys-dw-dp-improvements-v12-0-d42d3dc5bdd4@collabora.com
- rebase to latest drm-misc-next
- In "Register DP AUX on bridge attach", drop the now empty unbind
  function
- In "Fix incorrect resource lifetimes in bind callback", use
  drm_encoder_init() with an explicit drm_encoder_cleanup() in the
  Rockchip unbind and bind error paths instead of drmm_encoder_init(),
  so that the bridge is detached on unbind and not after devres already
  released IRQ, regmap and clocks. Unbinding with an open DRM file
  descriptor is still not safe in general, as rockchip_drm does not use
  drm_dev_unplug(); this is pre-existing and also affects the other
  Rockchip encoders. (Sashiko)
- In "Fix incorrect resource lifetimes in bind callback", keep the HPD
  work disabled until the bridge is attached and disable it and
  unregister DP AUX before disabling the IRQ in bridge detach (and the
  attach error path), so that in-flight AUX transfers do not stall
  (Sashiko)
- Add missing struct platform_device forward declaration in dw_dp.h
  (Sashiko)
- In "Add follow-up bridge support", use the same teardown order as
  bridge detach in the attach error path
- In "Fix AUX transfer timeout race condition", use regmap_set_bits(),
  regmap_clear_bits() and fsleep() for the AUX reset and document where
  the 10us delay comes from in commit message (Laurent Pinchart)
- In "Support software triggered OOB HPD", wait for the controller to
  debounce the forced HPD signal, so that the following connector
  detection does not read a stale HPD state (Sashiko)
- In "Support software triggered OOB HPD", declare and initialize the
  __free() variable in a single statement (Sashiko)
- In "Add Runtime PM support", take a runtime PM reference in
  dw_dp_bridge_edid_read(), which powers the PHY (Sashiko)
- In "Add Runtime PM support", keep the IRQ disabled during runtime
  resume until the HPD_HOT_PLUG event has been cleared, like
  dw_dp_reset() does. This avoids a spurious hotplug handler racing
  with whatever triggered the resume. The fixed 110ms sleep has been
  replaced with polling for HPD_HOT_PLUG. (Sashiko)
- In "Add Runtime PM support", force runtime suspend on driver removal,
  so that clocks and IRQ state are balanced when the device is still
  runtime active (e.g. power/control=on) (Sashiko)
- In "Add audio support", program the hardware using the stream channel
  count and pass the CEA audio infoframe from ALSA through unmodified,
  so that non-PCM audio is no longer rejected (Sashiko)
- In "Add audio support", only advertise the 16-24 bit I2S sample formats
  supported by the hardware (Sashiko)
- In "Add audio support", keep both audio clocks running while switching
  the audio interface (Sashiko)
- In "Add audio support", notify the audio codec about plug events from
  the hpd_notify callback after updating the EDID, so that ALSA jack
  detection and ELD work (Sashiko)
- In "Add audio support", set hdmi_audio_dai_port to -1, as the binding
  has no OF graph port for audio (Sashiko)
- In "Retrain on hotplug with pre-enabled link", skip the retrain when the
  link parameters have been reset by a failed detection (e.g. a branch
  device reporting no sink) (Sashiko)
- Dropped Acked-by from Andy Yan and Tested-by from Igor Paunovic on
  modified patches.
- Collect Tested-by from Ricardo Pardini, except for modified patches
- The -EPROBE_DEFER regression on LubanCat 5IO and Indiedroid Nova
  reported by Sashiko is caused by invalid USBDP graphs in their DTs.
  The DT fixes have been sent separately and are already applied:
  https://lore.kernel.org/linux-rockchip/20261127-rockchip-usb-c-dp-altmode-v2-0-77ee78869307@collabora.com/
- Known limitations of the link retraining, which are pre-existing and
  left for a follow-up series:
  * dp->link holds both the sink capabilities and the active link
    configuration. Retraining on hotplug uses the parameters from the
    previous detection, so if a different sink has been plugged in the
    meantime, training fails until the following modeset (reported by
    Sashiko). The proper fix is to store the trained link configuration
    separately and skip the retrain (or flag the link status as bad)
    when the sink changed.
  * Retraining can still race with a non-blocking atomic disable
    (reported again by Sashiko). Rechecking under connection_mutex is
    not sufficient, as commit_tail does not hold it. The proper fix is
    to wait for the pending commit like i915 does in
    intel_dp_retrain_link(), ideally as a helper shared with other
    drivers.

Changes in v12:
- Link to v11: https://patch.msgid.link/20260806-synopsys-dw-dp-improvements-v11-0-0d508505f383@collabora.com
- rebase to drm-misc-next (v7.4-rc2 based)
- Collect Reviewed-by/Acked-by from Andy Yan and Chaoyi Chen
- Collect Tested-by from Igor Paunovic
- Add new patch adding system PM support
- In patch adding runtime PM support - handle dw_dp_runtime_resume()
  error for the disabled runtime PM case (Sashiko)
- Hold audio lock in dw_dp_reset() to avoid ALSA race with controller
  reset (Sashiko)
- In Fix error handling for DP link enablement, avoid running
  drm_dp_link_power_down() when link is already down to avoid a
  stall (Sashiko)
- Do synchronized runtime PM put in bridge detach or attach error
  to ensure IRQ is balanced correctly during teardown (Sashiko)
- Add new patch to retrain when compositor kept output enabled, but
  display got replugged in between
- Move HPD enforcing debug message to generic bridge driver, to have
  them all in the same file and keeping the vendor specific glue as
  small as possible
- Ignored Sashiko complaining about sleeping in DRM atomic_enable,
  which is perfectly fine
- Ignored Sashiko complaining about dw_dp_hpd_work() being able to
  retrain link in parallel to dw_dp_link_disable from atomic_disable;
  this cannot run into SError. In worst case HPD is ignored when display
  is disabled at exactly the same time. It's not worth further
  increasing the size of this series for that.
- Ignored Sashiko's report, that a long_hpd IRQ might be overridden
  by a follow-up normal hpd. There is only so much we can do when
  IRQs are processed too slow. Caching interrupts for that reason
  makes no sense.
- Ignored Sashiko complaining about unchecked regmap_read, which
  cannot fail as it is for MMIO
- Ignored Sashiko's missing bandwidth check for explicitly negotiated
  downstream formats; pre-existing and unreachable with existing
  downstream bridges, which either use FIXED or return dw-dp's
  bandwidth-filtered format list

Changes in v11:
- Link to v10: https://patch.msgid.link/20260806-synopsys-dw-dp-improvements-v10-0-d84a26c303d6@collabora.com
- Move IRQ enablement slighty from before AUX bridge registration to directly
  afterwards in case there is a DP AUX related spurious interrupt
  (Sashiko)
- Cleanup SDP registers if there is an error in __dw_dp_audio_enable()
  (Sashiko)
- Clear XMIT_ENABLE in error handling of dw_dp_link_enable() (Sashiko)
- Move code to get next bridge to probe function, as it involves
  -EPROBE_DEFER; my previous change accidently broke modular build (Sashiko)

Changes in v10:
- Link to v9: https://patch.msgid.link/20260803-synopsys-dw-dp-improvements-v9-0-2e6e46135312@collabora.com
- Rework IRQ handling, so that the IRQ is enabled on bridge attach,
  dropping the patch introducing devm_work_autocancel() as that
  happens manually now during bridge detach (Sashiko)
- Update Fix error handling in dw_dp_link_enable(), so that it also
  ensures incorrect cleanup in dw_dp_link_disable(). While this kind
  of does two things now, it is one logical change and thus kept in
  one patch (Sashiko)
- Simplify IRQ handling in runtime PM patch and fix bisectability
  issue with runtime PM patch for generic bridge code applied, but
  runtime PM patch for Rockchip not yet applied
- Use 64 bit variables for matching the controller addresses, which
  is cleaner and future proof (Sashiko)
- Move all of the code previous patch versions added to dw_dp_bind
  and dw_dp_unbind to the bridge_attach/detach callbacks instead,
  which keeps dw_dp_bind nice and clean. It means that everything
  is properly initialized once the bridge has been attached.
- v9 got a Tested-by from Igor Paunovic <royalnet026@gmail.com>
  for RK3588 based Orange Pi 5 Plus (USB-C DP AltMode). I'm not
  carrying this over as quite a few patches changed due to the
  latest Sashiko feedback, even though I don't expect any
  regressions.

Changes in v9:
- Link to v8: https://patch.msgid.link/20260731-synopsys-dw-dp-improvements-v8-0-ac1e6a75782f@collabora.com
- Add yet another patch, which fixes missing resorce cleanups when
  dw_dp_link_enable() runs into errors (Sashiko)
- Acquire audio_lock guard in dw_dp_audio_mute_stream (Sashiko)
- Ensure dp->bridge.dev is set in dw_dp_hpd_work (Sashiko)
- Error out if hardware returns more bytes then requested by
  DP AUX transfer (Sashiko)
- The other Sashiko problems reported on v8 are false positives
  as far as I can tell

Changes in v8:
- Link to v7: https://patch.msgid.link/20260728-synopsys-dw-dp-improvements-v7-0-b7640fa8cf48@collabora.com
- Add new patch moving DP AUX bridge registration into
  bridge_attach/detach callbacks, which simplifies cleanup and ensures
  it is (un)registered at the right point in time (Sashiko)
- Update Fix incorrect resource lifetimes in bind callback patch to
  ensure at the end of the probe, the device is fully functional,
  also only register the bridge once all necessary bits are available
  as it is in theory reachable at this point (Sashiko)
- Update the patch cancelling HPD worker to simply use
  devm_work_autocancel() as a result of this rework
- Add a new patch describing why the reset line state is not explicitly
  changed (Sashiko)
- Merge the two patches for the AUX transfer timeout handling to avoid a
  temporary race condition and synchronize IRQs after the reset to fix
  yet another race condition (Sashiko)
- Add a new patch to properly support short I2C reads (Sashiko)
- Rework Runtime PM handling again, so that the OOB handling is done
  before the 100ms sleep. Also ensure it is enabled at the right point
  in time after the cleanup changes. (Sashiko)
- Add new patch to drop useless reservation for SDP slot 0, which
  fix a race condition (Sashiko)
- Also restore audio mute status when audio functionality is restored
  after atomic disable/enable cycle (Sashiko)
- Setup SDP audio frame channel_allocation according to information
  received from ALSA (Sashko)
- Sashiko feedback ignored by me and that may or may not appear again
  in this version as Sashiko does not seem to properly take the whole
  series into account and thus probably ignores the changelog
  * A divide-by-zero vulnerability exists in dw_dp_video_enable when
    processing a display mode with a clock value of 1; I believe this
    clock cannot drive a real mode
  * I2C-over-AUX reply status (NACK/DEFER) is silently discarded,
    causing deferred I2C transactions to falsely succeed and return
    garbage data; this is a false positive. It seems Sashiko got
    confused by the bit patterns. Nothing is discarded.
  * Potential Use-After-Free of the connector and encoder due to missing
    DRM device reference in OOB hotplug event handling; Sashiko
    missed that drm_for_each_bridge_in_chain() is now the renamed
    drm_for_each_bridge_in_chain_scoped().
  * Missing runtime PM acquisition in out-of-band HPD callbacks leads to
    SError crashes once runtime PM is enabled; Sashiko failed to
    notice that Runtime PM is only introduced in a later patch
  * Calling a sleeping function (msleep) from a runtime PM resume
    callback that is reachable from an atomic commit path; Sashiko
    failed to understand that atomic DRM functions may sleep
  * Missing system sleep callbacks prevent the device and its power
    domain from suspending during system sleep for native DP
    configurations; this needs separate investigation considering
    system sleep is broken on recent Rockchip platforms (same error
    appears a few times)
  * There is a bunch of pre-existing issues that are fixed later
    in the series

Changes in v7:
- Link to v6: https://lore.kernel.org/r/20260724-synopsys-dw-dp-improvements-v6-0-041d99a19c4e@collabora.com
- Move drm_bridge_add() to probe and only attach it in the bind
  function, as the object is re-used and not fully cleared by
  drm_bridge_remove (Sashiko)
- Add a new patch resetting the DP AUX sub-controller on message
  timeout to have decent error recovery (Sashiko)
- Fix dp_dp_rockchip_get_vo_grf -> dw_dp_rockchip_get_vo_grf (Sashiko)
- Introduce pm_active in the PM runtime patch, to early exit
  on atomic_disable when atomic_enable failed to get runtime
  PM enabled (Sashiko)
- Introduce drm_bound in the PM runtime patch, which is (un)set
  when the driver is bound to a DRM encoder and used to enable
  IRQ enabling in the runtime PM handlers. This in turn protects
  the system of potential spurious interrupts. (Sashiko)
- In the audio patch, fix support for hotplug with a running
  audio stream. (Sashiko)
- To avoid further blowing up the series, I've decided not to
  act on these "pre-existing" issues reported by Sashiko. I
  think it makes sense to handle them separately:
    * Short HPD and Long HPD events share a single boolean state
      variable, causing critical hot plug events to be lost if
      interrupts arrive in quick succession.
    * DP AUX lifetime complains (registered too early / unregistered
      too late); reported multiple times
    * The driver fails to support DP AUX short reads, incorrectly
      rejecting them with -EBUSY instead of returning the number
      of bytes successfully transferred, which breaks I2C-over-AUX.
- Collected Reviewed-by from Krzysztof Kozlowski on the
  DT binding patch

Changes in v6:
- Link to v5: https://lore.kernel.org/r/20260724-synopsys-dw-dp-improvements-v5-0-9445c2e87441@collabora.com
- Fix overlong commit message in mutex patch
- Update MEDIA_BUS_FMT_FIXED patch, to use input format as output format
  when output format is MEDIA_BUS_FMT_FIXED (Sashiko)
- Drop patch moving dw_dp_bridge_atomic_get_output_bus_fmts (no longer
  needed)
- Reword the comment about platforms other than RK3576 and RK3588
  shouldn't get the VO GRF from the USBDP to make it more obvious
  that no such platform exist at the moment and thus the alternative
  path will not be implemented at this point in time (Sashiko)
- Update the runtime PM code to have much better error handling
  as well as support for platforms not using runtime PM (Sashiko)
- Update the runtime PM code to keep the device suspended when
  probed, but unbound as a nice side effect
- Fix error handling for dw_dp_audio_infoframe_send() in audio
  patch (Sashiko)
- Fix typo in sample width check in audio patch (Sashiko)
- Improve cleanup of SDP in audio patch (Sashiko)

Changes in v5:
- Link to v4: https://lore.kernel.org/r/20260721-synopsys-dw-dp-improvements-v4-0-f0f4a4ede712@collabora.com
- Add new patch to cancel pending HPD work on unbind (Sashiko)
- Add new patch to add missing mutex cleanups on module removal (Sashiko)
- Add new patch moving dw_dp_bridge_atomic_get_output_bus_fmts
- Update MEDIA_BUS_FMT_FIXED patch to avoid fixed RGB888 format
  and instead use whatever works for the negotiated bandwidth (Sashiko)
- Add more error checking for runtime PM patches (Sashiko)
- Ensure runtime PM is held in interrupt handler (Sashiko)
- Fix usbc_mode logic inversion for runtime PM in unbind (Sashiko)
- Move sleep for HPD_HOT_PLUG from hotplug handler to runtime
  resume function; no need to sleep when runtime PM is kept
  active and runtime PM resume is a slow operation anyways. (Sashiko)
- Add new patch to protect sdp_reg_bank from concurrent access (Sashiko)
- Add new patch to use regmap_set_bits in dw_dp_send_sdp()
- Update DT binding patch to be all about the selected solution and
  mention the ABI break
- Clear SDP in the audio patch on unprepare (Sashiko)
- Add a comment, that only 1,2 or 8 channels are supported (Sashiko)
- Error out on unsupported sample_width (Sashiko)
- Fix missing error check for clock enable (Sashiko)

Changes in PATCHv4:
 - Link to v3: https://lore.kernel.org/all/20260612-synopsys-dw-dp-improvements-v3-0-dc61e6352508@collabora.com/
 - Drop "Simplify driver data setting" (effectively reverted later on)
 - Add "Fix incorrect resource lifetimes in bind callback", which
   affects all following patches quite a bit (Sashiko)
 - Update "Add follow-up bridge support" to mention that fatal errors
   are fine (Sashiko)
 - Update "Add out-of-band HPD notify handler" to use
   drm_for_each_bridge_in_chain() instead of
   drm_for_each_bridge_in_chain_scoped() required after rebase to
   latest drm-misc-next
 - Add 100ms sleep in hpd detect functions after runtime resume in the
   "Add Runtime PM support" patch (Andy Yan)
 - Keep runtime PM enabled if DP is used without USB-C to avoid missing
   HPD signals in "Add Runtime PM support" patch (Andy Yan)
 - Update patch description of DT binding patch and drop RFC tag
 - Use pm_runtime_resume_and_get() in the audio startup function, which
   allows easy error handling (Sashiko)
 - Avoid updating audio_interface in the audio prepare function when
   an error related early exit happens (Sashiko)
 - Add error handling for clock prepare calls in audio prepare function
   (Sashiko)

Changes in PATCHv3:
- Link to v2: https://lore.kernel.org/r/20260501-synopsys-dw-dp-improvements-v2-0-d7e7f6bac77f@collabora.com
- Collect Reviewed-by on "Simplify driver data setting" patch (Andy Yan)
- Use of_drm_get_bridge_by_endpoint instead of devm_drm_of_get_bridge (Luca Ceresoli)
- Use FIELD_PREP_WM16 instead of FIELD_PREP_WM16_CONST (Chaoyi Chen)
- Rebase to latest drm-misc-next (Dropped Cristian's patches)

Changes in PATCHv2:
 * Link to v1: https://lore.kernel.org/r/20260326-synopsys-dw-dp-improvements-v1-0-501849162290@collabora.com
 * rebased to latest drm-misc-next
 * prepended the Patches from Cristian's cleanup series, as they also
   needed a rebase and should be merged first
   https://lore.kernel.org/dri-devel/20260327-drm-rk-fixes-v3-0-fd2e6900c08c@collabora.com/
 * fix issue with the audio stream (un)prepare handling in last patch

Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
Sebastian Reichel (22):
      drm/bridge: synopsys: dw-dp: Register DP AUX on bridge attach
      drm/bridge: synopsys: dw-dp: Fix incorrect resource lifetimes in bind callback
      drm/bridge: synopsys: dw-dp: Fix error handling for DP link enablement
      drm/bridge: synopsys: dw-dp: Document missing reset line deassert
      drm/bridge: synopsys: dw-dp: Add missing mutex cleanups on module removal
      drm/bridge: synopsys: dw-dp: Fix AUX transfer timeout race condition
      drm/bridge: synopsys: dw-dp: Fix support for short I2C reads
      drm/bridge: synopsys: dw-dp: Free output_fmts when none are valid
      drm/bridge: synopsys: dw-dp: Support MEDIA_BUS_FMT_FIXED
      drm/bridge: synopsys: dw-dp: Add follow-up bridge support
      drm/bridge: Add out-of-band HPD notify handler
      drm/bridge: synopsys: dw-dp: Support software triggered OOB HPD
      drm/rockchip: dw_dp: Implement out-of-band HPD handling
      drm/bridge: synopsys: dw-dp: Add Runtime PM support
      drm/rockchip: dw_dp: Add runtime PM support
      drm/rockchip: dw_dp: Add system PM support
      drm/bridge: synopsys: dw-dp: Protect sdp_reg_bank from concurrent access
      drm/bridge: synopsys: dw-dp: Drop useless reservation of first slot
      drm/bridge: synopsys: dw-dp: Clear only enabled SDPs on atomic disable
      drm/bridge: synopsys: dw-dp: Use regmap_set_bits in dw_dp_send_sdp
      dt-bindings: display: rockchip: dw-dp: Fix sound DAI cells
      drm/bridge: synopsys: dw-dp: Add audio support

Yury Smirnov (1):
      drm/bridge: synopsys: dw-dp: Retrain on hotplug with pre-enabled link

 .../bindings/display/rockchip/rockchip,dw-dp.yaml  |   9 +-
 drivers/gpu/drm/bridge/synopsys/dw-dp.c            | 856 +++++++++++++++++++--
 drivers/gpu/drm/display/drm_bridge_connector.c     |   6 +
 drivers/gpu/drm/rockchip/dw_dp-rockchip.c          | 210 ++++-
 include/drm/bridge/dw_dp.h                         |  15 +-
 include/drm/drm_bridge.h                           |  14 +
 6 files changed, 997 insertions(+), 113 deletions(-)
---
base-commit: a2ed11ba63f14b369c5d52b524e83a796338218f
change-id: 20260325-synopsys-dw-dp-improvements-7da2e98df1dd

Best regards,
--  
Sebastian Reichel <sebastian.reichel@collabora.com>

