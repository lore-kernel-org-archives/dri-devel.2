Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC99606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=charmers.ai header.i=@charmers.ai header.a=rsa-sha256 header.s=google header.b=z0A+lk1W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C89D10FFFA;
	Wed,  2 Dec 2026 09:31:03 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A46210E47F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 01:57:36 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-386c4d2e2ccso12854963eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 17:57:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796176655; cv=none;
 d=google.com; s=arc-20260327;
 b=i0TgZ4j66HihKFgGCY/IVUByxybdIqz217f/gfeh6RY6GU7NfrxWx5PVxRXR1keneC
 mqpKliy7yL8E6tah8WOjOXztyvsV7ltugI+B+KHn7AX3i50k7alZZLy4uz+sV3w2JDja
 SnrxWBwujGiRBrtlGgFYj3M0YEHZJzs0BqeUHpDs+s15PDg7mQkkqYqHCGdAl4VCjeo3
 4D6k4yU7ZsmPTtglMo+j2+8iiiSuA9RDVOvb7bPD5Vs/hJp7061/89RKmEVLYxf/g2QW
 trhV4lWsLSbPUtViF8TgEcz/uetOyWjIgp2WazBfILoEFZSi+GDKdA2tYojDXyBX8rdt
 X0Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:references:in-reply-to:from
 :mime-version:dkim-signature;
 bh=Mm5GEPG8dcPBb0ulbhyaIOaoIElNRpvBzeTr7RUah5U=;
 fh=yKppi1GlGjwR7FLY/MGu9pRerJNpArS6PslCbPlOSD8=;
 b=gb4OGMcT1KWPBIhZgLzWc7HfyfPRPzin5rdUqhpTQ2fmjIezb+snZcd4vBFrG7kmpl
 KbSs6GabyyEhzxmTHJTmYR4zRKqEUbA1FdJ/D77GX0qxpd51XOfACxjrJM9MtcQyNE0U
 fBkTOCQ7ieKhyb5eqEUXuxbx6IbC8WR7LqFb6NN/FYm65WozOv3Eii2ZikYbSn4WQi6d
 SZZUStsUcpKBXDbqIHrRg7vmkZpEBn4s3Z0g8rqdzXHKTfSHZQrghO2X6nJ3ol/wFWfl
 F0kDB1DkqRSxz9ZjpY2x5qFp01+u+nQ6JT/9Ntv3Dl5yWAhSvmpenCyRTeb2HdDP7J5T
 LDBA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=charmers.ai; s=google; t=1796176655; x=1796781455; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:references:in-reply-to
 :from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Mm5GEPG8dcPBb0ulbhyaIOaoIElNRpvBzeTr7RUah5U=;
 b=z0A+lk1Wg8a/SMNbG+zklcfvsJK76LQNakXiBfeaeZ2z/ne+ExMTWDi3YKnmvRORpx
 1wky2tRAcNTmp1ONV4beeLP+hYtBWK+PRh1Mlm5ENOzJWF7mntgKiH4O4OUGzADaanJX
 R/8k4st6778Dhe+8iiHdo/TUAPw+VMs4XEUn9FhMMjMglEhwrIx9NLByQQeRi9wX4mZw
 5Tgv9gb5UTP9PcNZRkqp8j7dclFq+zEqcJZT1fn21z7okSrUPTRdRYA5+msBXvN8Y73l
 2o2i/V8YRIOpQI4Uo+dLqjoRxy6YOMCDzKiVgBYtTk/Sp3fKoftr5gYyP5WIqogPohHr
 RPMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796176655; x=1796781455;
 h=content-type:cc:to:subject:message-id:date:references:in-reply-to
 :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Mm5GEPG8dcPBb0ulbhyaIOaoIElNRpvBzeTr7RUah5U=;
 b=WzFBt2/G6d5E6Opl5Itn2bsRXmQOTbK8xHbIJdzsBRFTCtqwZLoQqTeuiSymJDR0n0
 gbn3YwJyPfwDGVW/Q/Mhhfq4OXSNkdVJAE6XfvHSoh0k/jOUQp8v1eDcafdLusJuAOZZ
 UJngFOH8lZWdAD7QqRDCzuMs4D1La+APlU3qFMbd2vBDBStE13bME5Zl3OYG5Yk7Z4Vj
 RF9NF9z0EGCtRLJd9QeE3Iu+c3iZ9Y6qqxNNAYu9Mv1nwHgeM0Lg8W2vE2MZSNbtyLba
 DR2LZekT2uDEslwVJfXXH23T97ILP/cdPiwSJi7zQaSmxx/6Xo6ejRwoi+EnHYs3yf8/
 WbOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE6PUZs6pmqvr+aNSD+QT4REHlDXD/ifcas44KYnK4rVEgODywVnSZS94dLBI3WnnZxz/nRMq0o3nc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z84PKSXo05RcFf0J7dbILZyJhhIG+bFD7SluVgefNudHbbLO8qX
 9RMsbAk+8fgdFATdLkGooRH3Es2Ui77RpI5C25F7smBTnAtGVdUkPFmobuJm0xF9n5s5gYAwTLw
 fYF1DFhAta7nBvd5+vVn2ypQtsB1lbyotD76rYo//cg==
X-Gm-Gg: AZFdTZfBVFUZ2nqaKsNUUKKUWznPwGjuwQQnGxO3GyNnUToRT8PdkHMb74c2o5VGPEI
 aYShNpbBTO2CVq47bN6u1/4g2CyCZtd6UAvpPCWBdcp2Vbcp8/mR1F/9THRN/e75TAu5VBmE45m
 2X9tn9tohzuuTJadDJAJTye+s7RRINcNsblk8tIuamgwLmxPcc9OHfBJt9PggBHdV46IYAqkAat
 ckGzCJUHmFPOnYfh6vRI7wizzIJ2hlWYF17wkI1+w2V1u7FLqLrvoGy1wLf/Op7CPIyzJDQoXDd
 +IWfLcoZYZIug0+WkW1NOG3KQysKjSfaHTHFlU9AhgFMmQfv/GOp+MINOgXmzpsV7GGn5uvnuaq
 0bj7UHA3maRr/pm6Rta0PuzU8keDGZXwbQqKCZynxqGGptEZrKnWgTtXy
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id
 5a478bee46e88-3869e22cc7emr39547825eec.35.1796176654693; Tue, 01 Dec 2026
 17:57:34 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Wed, 2 Dec 2026 01:57:32 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: ed@charmers.ai
In-Reply-To: <20261123102740.1389-1-atharvatiwarilinuxdev@gmail.com>
References: <20261123102740.1389-1-atharvatiwarilinuxdev@gmail.com>
Date: Wed, 2 Dec 2026 01:57:32 +0000
X-Gm-Features: Aa3M54pp7BnPGdfpYftV6fKgihoK3A1SYTFmGfFtyR_wrtQUDxX6j-4o0PEHXSE
Message-ID: <CA+8hrDhniU1H7=0oC5GuJHtJaWEfyEX7_HXL0XrqFAbCRu4=gA@mail.gmail.com>
Subject: Re: [PATCH v3] drm/amd/amdgpu: Add 5K Support for iMac20, 1 and iMac20,
 2
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: diainquiries@protonmail.com, dev@deq.rocks, alexander.deucher@amd.com, 
 christian.koenig@amd.com, airlied@gmail.com, simona@ffwll.ch, 
 harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Atharva,

Thanks for changing the timing check. I reran the mismatched-mode
test from my November 15 reply on the same iMac20,1. V3 passed all
nine trials without a GPU hang, whereas v2 hung in all three trials.

Cold starts, display sleep and wake, and suspend/resume passed
with and without the Cinema Display. One reboot stalled before
the mode test for an unknown reason.

Tested-by: Ed Schofield <ed@charmers.ai>
Signed-off-by: Ed Schofield <ed@charmers.ai>

For v4, please use ed@charmers.ai for both my Co-developed-by and
Signed-off-by trailers.

Thanks,
Ed


On Mon, 23 Nov 2026 05:27:32 -0500, Atharva Tiwari
<atharvatiwarilinuxdev@gmail.com> wrote:
> This code adds support for 5K in iMac20,1 and iMac20,2 with
> support of changing resolutions.
>
> 0x4F1 is an Apple-specific DPCD register on the iMac 5K TCON that
> selects tile mode: with 0x4F1 = 0 the panel comes up as a single
> 3840x2160 display, and with 0x4F1 = 1 it is driven as 5120x2880 over
> two tiles.
>
> On these iMacs, 0x4F1 = 1 is also required for the SMU to boot
> properly. With it unset at SMU init, we see crashes in 5/10 boots even
> with the 5K support applied (UCLK still works). With it set, or with the
> display IP block initialized before SMU, crashes drop to 0/10.
>
> To avoid depending on the bootloader, init the display IP block before
> SMU on DMI-matched iMac20,1/20,2, so 0x4F1 is set before SMU init.
>
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/4455
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/4895
>
> (Tested on iMac20,1 and iMacPro1,1)
>
> Tested-by: Doitall <diainquiries@protonmail.com>
> Co-developed-by: Ed Schofield <ed@aicharmers.com>
> Signed-off-by: Ed Schofield <ed@aicharmers.com>
> Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
> Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
> ---
> Changes in v3:
> - Restricted the display to 10bpc
> Changes in v2:
> - Added check to remove thunderbolt devices from 5K list
> - defined 0x4f1 as DP_APPLE_5K_TILE_MODE
> - Added iMacPro1,1 to 5K list
>
>  drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 43 +++++++++++++++++--
>  .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 28 ++++++++++++
>  .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  7 +++
>  .../display/amdgpu_dm/amdgpu_dm_connector.c   | 35 +++++++++++++--
>  .../amd/display/amdgpu_dm/amdgpu_dm_quirks.c  | 38 +++++++++++++++-
>  .../gpu/drm/amd/display/dc/core/dc_resource.c |  9 ++++
>  drivers/gpu/drm/amd/display/dc/dc.h           |  2 +
>  drivers/gpu/drm/amd/display/dc/dc_dp_types.h  |  2 +
>  .../amd/display/dc/hwss/dce110/dce110_hwseq.c | 37 ++++++++++++++--
>  .../drm/amd/display/dc/link/link_detection.c  | 13 ++++++
>  .../gpu/drm/amd/display/dc/link/link_dpms.c   |  3 ++
>  .../display/dc/link/protocols/link_dp_phy.c   |  5 +++
>  .../dc/link/protocols/link_dp_training.c      | 10 ++++-
>  13 files changed, 219 insertions(+), 13 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> index 890792a94..a907d5629 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> @@ -21,6 +21,7 @@
>   *
>   */
>
> +#include <linux/dmi.h>
>  #include <linux/firmware.h>
>  #include <linux/kernfs.h>
>
> @@ -3412,8 +3413,34 @@ static int amdgpu_discovery_set_ualink_ip_blocks(struct amdgpu_device *adev)
>  	return 0;
>  }
>
> +static const struct dmi_system_id imac5k_table[] = {
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "iMac20,1"),
> +		},
> +	},
> +	{
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "iMac20,2"),
> +		},
> +	},
> +	{}
> +};
> +
> +static bool amdgpu_discovery_is_imac5k(struct amdgpu_device *adev)
> +{
> +	if (pci_is_thunderbolt_attached(adev->pdev) ||
> +	    dev_is_removable(&adev->pdev->dev))
> +		return false;
> +
> +	return dmi_check_system(imac5k_table);
> +}
> +
>  int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
>  {
> +	bool imac5k;
>  	int r;
>
>  	switch (adev->asic_type) {
> @@ -4026,15 +4053,25 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
>  		}
>  	}
>
> +	/* TODO: We should enable 5K in EFI and remove this quirk */
> +	imac5k = amdgpu_discovery_is_imac5k(adev);
> +	if (unlikely(imac5k)) {
> +		r = amdgpu_discovery_set_display_ip_blocks(adev);
> +		if (r)
> +			return r;
> +	}
> +
>  	if (likely(adev->firmware.load_type == AMDGPU_FW_LOAD_PSP)) {
>  		r = amdgpu_discovery_set_smu_ip_blocks(adev);
>  		if (r)
>  			return r;
>  	}
>
> -	r = amdgpu_discovery_set_display_ip_blocks(adev);
> -	if (r)
> -		return r;
> +	if (likely(!imac5k)) {
> +		r = amdgpu_discovery_set_display_ip_blocks(adev);
> +		if (r)
> +			return r;
> +	}
>
>  	r = amdgpu_discovery_set_gc_ip_blocks(adev);
>  	if (r)
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 5b634ae07..ea0af1fdd 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -639,6 +639,8 @@ static int amdgpu_dm_init(struct amdgpu_device *adev)
>  	retrieve_dmi_info(&adev->dm);
>  	if (adev->dm.edp0_on_dp1_quirk)
>  		init_data.flags.support_edp0_on_dp1 = true;
> +	if (adev->dm.imac5K_support)
> +		init_data.flags.imac5K_support = true;
>
>  	if (adev->dm.bb_from_dmub)
>  		init_data.bb_from_dmub = adev->dm.bb_from_dmub;
> @@ -1967,6 +1969,11 @@ static int dm_resume(struct amdgpu_ip_block *ip_block)
>  		dc_exit_ips_for_hw_access(dm->dc);
>  		WARN_ON(!dc_commit_streams(dm->dc, &commit_params));
>
> +		if (dm->dc->config.imac5K_using_5K) {
> +			const u8 value = 1;
> +
> +			core_link_write_dpcd(dm->dc->links[0], DP_APPLE_5K_TILE_MODE, &value, 1);
> +		}
>  		dm_gpureset_commit_state(dm->cached_dc_state, dm);
>
>  		dm_gpureset_toggle_interrupts(adev, dm->cached_dc_state, true);
> @@ -4739,6 +4746,27 @@ static void amdgpu_dm_commit_streams(struct drm_atomic_commit *state,
>  	dc_exit_ips_for_hw_access(dm->dc);
>  	WARN_ON(!dc_commit_streams(dm->dc, &params));
>
> +	if (dm->imac5K_support) {
> +		for_each_new_crtc_in_state(state, crtc, new_crtc_state, i) {
> +			dm_new_crtc_state = to_dm_crtc_state(new_crtc_state);
> +
> +			if (!dm_new_crtc_state->stream)
> +				continue;
> +
> +			if (dm_new_crtc_state->stream->signal != SIGNAL_TYPE_EDP)
> +				continue;
> +
> +			if (new_crtc_state->mode.vdisplay == 2880 &&
> +			    new_crtc_state->mode.hdisplay == 2560) {
> +				u8 value = 1;
> +
> +				core_link_write_dpcd(dm->dc->links[0],
> +						     DP_APPLE_5K_TILE_MODE, &value, 1);
> +				dm->dc->config.imac5K_using_5K = true;
> +			} else
> +				dm->dc->config.imac5K_using_5K = false;
> +		}
> +	}
>  	bool frl_stream_found = false;
>
>  	for (i = 0; i < params.stream_count; i++) {
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> index 1b91fe4c3..65a2330c6 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> @@ -698,6 +698,13 @@ struct amdgpu_display_manager {
>  	 */
>  	bool edp0_on_dp1_quirk;
>
> +	/**
> +	 * @imac5K_support:
> +	 *
> +	 * quirk for iMac that support 5K
> +	 */
> +	bool imac5K_support;
> +
>  	/**
>  	 * @dpia_aux_lock:
>  	 *
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> index 2b81396bd..e51ca7c95 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
> @@ -123,6 +123,14 @@ STATIC_IFN_KUNIT int dm_encoder_helper_atomic_check(struct drm_encoder *encoder,
>  				       drm_mode_vrefresh(adjusted_mode));
>  			dm_new_connector_state->scaling = RMX_ASPECT;
>  		}
> +
> +		/* The 5K panel reports no scaling info, scale every non 5K mode to full */
> +		if (aconnector->dc_link && aconnector->dc_link->dc->config.imac5K_support) {
> +			if (crtc_state->mode.vdisplay != 2880)
> +				dm_new_connector_state->scaling = RMX_FULL;
> +			else
> +				dm_new_connector_state->scaling = RMX_OFF;
> +		}
>  		return 0;
>  	}
>
> @@ -3130,9 +3138,19 @@ STATIC_IFN_KUNIT int amdgpu_dm_connector_get_modes(struct drm_connector *connect
>  	const struct drm_edid *drm_edid = amdgpu_dm_connector->drm_edid;
>  	struct dc_link_settings *verified_link_cap = &dc_link->verified_link_cap;
>  	const struct dc *dc = dc_link->dc;
> +	struct dc_sink *sink = amdgpu_dm_connector->dc_sink;
>
>  	encoder = amdgpu_dm_connector_to_encoder(connector);
>
> +	if (dc->config.imac5K_support && sink &&
> +	    sink->link->link_index == 1 && !connector->edid_blob_ptr) {
> +		const struct drm_edid *kept = drm_edid_alloc(sink->dc_edid.raw_edid,
> +							     sink->dc_edid.length);
> +
> +		drm_edid_connector_update(connector, kept);
> +		drm_edid_free(kept);
> +	}
> +
>  	if (!drm_edid) {
>  		amdgpu_dm_connector->num_modes =
>  				drm_add_modes_noedid(connector, 640, 480);
> @@ -3312,11 +3330,20 @@ void amdgpu_dm_connector_init_helper(struct amdgpu_display_manager *dm,
>  				adev->mode_info.underscan_vborder_property,
>  				0);
>
> -	if (!aconnector->mst_root)
> -		drm_connector_attach_max_bpc_property(&aconnector->base, 8, 16);
> +	if (!aconnector->mst_root) {
> +		if (dm->imac5K_support && link_index <= 1)
> +			drm_connector_attach_max_bpc_property(&aconnector->base, 10, 10);
> +		else
> +			drm_connector_attach_max_bpc_property(&aconnector->base, 8, 16);
> +	}
>
> -	aconnector->base.state->max_bpc = 16;
> -	aconnector->base.state->max_requested_bpc = aconnector->base.state->max_bpc;
> +	if (dm->imac5K_support && link_index <= 1) {
> +		aconnector->base.state->max_bpc = 10;
> +		aconnector->base.state->max_requested_bpc = 10;
> +	} else {
> +		aconnector->base.state->max_bpc = 16;
> +		aconnector->base.state->max_requested_bpc = aconnector->base.state->max_bpc;
> +	}
>
>  	if (connector_type == DRM_MODE_CONNECTOR_HDMIA) {
>  		/* Content Type is currently only implemented for HDMI. */
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c
> index 259966703..a84ff90ef 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_quirks.c
> @@ -33,11 +33,13 @@
>  struct amdgpu_dm_quirks {
>  	bool aux_hpd_discon;
>  	bool support_edp0_on_dp1;
> +	bool imac5K_support;
>  };
>
>  static struct amdgpu_dm_quirks quirk_entries = {
>  	.aux_hpd_discon = false,
> -	.support_edp0_on_dp1 = false
> +	.support_edp0_on_dp1 = false,
> +	.imac5K_support = false,
>  };
>
>  static int edp0_on_dp1_callback(const struct dmi_system_id *id)
> @@ -52,6 +54,12 @@ static int aux_hpd_discon_callback(const struct dmi_system_id *id)
>  	return 0;
>  }
>
> +static int imac5K_support_callback(const struct dmi_system_id *id)
> +{
> +	quirk_entries.imac5K_support = true;
> +	return 0;
> +}
> +
>  static const struct dmi_system_id dmi_quirk_table[] = {
>  	{
>  		.callback = aux_hpd_discon_callback,
> @@ -151,6 +159,27 @@ static const struct dmi_system_id dmi_quirk_table[] = {
>  			DMI_MATCH(DMI_PRODUCT_NAME, "HP ProBook 465 16 inch G11 Notebook PC"),
>  		},
>  	},
> +	{
> +		.callback = imac5K_support_callback,
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "iMac20,1"),
> +		},
> +	},
> +	{
> +		.callback = imac5K_support_callback,
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "iMac20,2"),
> +		},
> +	},
> +	{
> +		.callback = imac5K_support_callback,
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Apple Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "iMacPro1,1"),
> +		},
> +	},
>  	{}
>  	/* TODO: refactor this from a fixed table to a dynamic option */
>  };
> @@ -162,6 +191,7 @@ void retrieve_dmi_info(struct amdgpu_display_manager *dm)
>
>  	dm->aux_hpd_discon_quirk = false;
>  	dm->edp0_on_dp1_quirk = false;
> +	dm->imac5K_support = false;
>
>  	dmi_id = dmi_check_system(dmi_quirk_table);
>
> @@ -176,6 +206,12 @@ void retrieve_dmi_info(struct amdgpu_display_manager *dm)
>  		dm->edp0_on_dp1_quirk = true;
>  		drm_info(dev, "support_edp0_on_dp1 attached\n");
>  	}
> +	if (quirk_entries.imac5K_support &&
> +	    !pci_is_thunderbolt_attached(dm->adev->pdev) &&
> +	    !dev_is_removable(&dm->adev->pdev->dev)) {
> +		dm->imac5K_support = true;
> +		drm_info(dev, "imac5K_support attached\n");
> +	}
>  }
>  EXPORT_IF_KUNIT(retrieve_dmi_info);
>
> diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
> index 187486d97..e62f14f04 100644
> --- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
> +++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
> @@ -711,6 +711,15 @@ bool resource_are_streams_timing_synchronizable(
>  				!= stream2->timing.pix_clk_100hz)
>  		return false;
>
> +	if (stream1->ctx->dc->config.imac5K_support &&
> +			((stream1->signal == SIGNAL_TYPE_EDP &&
> +			  stream2->signal == SIGNAL_TYPE_DISPLAY_PORT &&
> +			  stream2->link->link_index == 1) ||
> +			 (stream2->signal == SIGNAL_TYPE_EDP &&
> +			  stream1->signal == SIGNAL_TYPE_DISPLAY_PORT
> +			  && stream1->link->link_index == 1)))
> +		return true;
> +
>  	if (stream1->clamping.c_depth != stream2->clamping.c_depth)
>  		return false;
>
> diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
> index d3c484f45..a0b746250 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc.h
> @@ -635,6 +635,8 @@ struct dc_config {
>  	struct spl_sharpness_range dcn_sharpness_range;
>  	struct spl_sharpness_range dcn_override_sharpness_range;
>  	bool no_native422_support;
> +	bool imac5K_support;
> +	bool imac5K_using_5K;
>  };
>
>  enum visual_confirm {
> diff --git a/drivers/gpu/drm/amd/display/dc/dc_dp_types.h b/drivers/gpu/drm/amd/display/dc/dc_dp_types.h
> index b0e91b321..09bcb1600 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc_dp_types.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc_dp_types.h
> @@ -1510,6 +1510,8 @@ struct dp_trace {
>  /* TODO - This is a temporary location for any new DPCD definitions.
>   * We should move these to drm_dp header.
>   */
> +/* Apple 5K iMac TCON, 1 drives the panel as two tiles */
> +#define DP_APPLE_5K_TILE_MODE				0x4F1
>  #ifndef DP_LINK_SQUARE_PATTERN
>  #define DP_LINK_SQUARE_PATTERN				0x10F
>  #endif
> diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
> index 7b3aa02dd..aba1dc9b4 100644
> --- a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
> +++ b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
> @@ -2656,7 +2656,8 @@ enum dc_status dce110_apply_ctx_to_hw(
>  	struct dce_hwseq *hws = dc->hwseq;
>  	struct dc_bios *dcb = dc->ctx->dc_bios;
>  	enum dc_status status;
> -	unsigned int i;
> +	unsigned int i, n, enable_order[MAX_PIPES];
> +	int primary = -1, companion = -1;
>  	bool was_hpo_acquired = resource_is_hpo_acquired(dc->current_state);
>  	bool is_hpo_acquired = resource_is_hpo_acquired(context);
>
> @@ -2664,6 +2665,32 @@ enum dc_status dce110_apply_ctx_to_hw(
>  	if (dc->config.use_pipe_ctx_sync_logic)
>  		reset_syncd_pipes_from_disabled_pipes(dc, context);
>
> +	for (i = 0; i < dc->res_pool->pipe_count; i++) {
> +		struct pipe_ctx *pipe = &context->res_ctx.pipe_ctx[i];
> +
> +		enable_order[i] = i;
> +		if (!dc->config.imac5K_support || !pipe->stream ||
> +		    pipe->top_pipe || pipe->prev_odm_pipe)
> +			continue;
> +		if (pipe->stream->link->link_index == 0)
> +			primary = i;
> +		else if (pipe->stream->link->link_index == 1)
> +			companion = i;
> +	}
> +	if (companion >= 0 && primary > companion) {
> +		enable_order[companion] = primary;
> +		enable_order[primary] = companion;
> +	}
> +
> +	if (primary >= 0 && companion >= 0) {
> +		struct pipe_ctx *old = &dc->current_state->res_ctx.pipe_ctx[primary];
> +		struct dc_link *right = context->res_ctx.pipe_ctx[companion].stream->link;
> +
> +		if (!old->stream ||
> +		    pipe_need_reprogram(old, &context->res_ctx.pipe_ctx[primary]))
> +			right->link_state_valid = false;
> +	}
> +
>  	/* Reset old context */
>  	/* look up the targets that have been removed since last commit */
>  	hws->funcs.reset_hw_ctx_wrap(dc, context);
> @@ -2705,10 +2732,12 @@ enum dc_status dce110_apply_ctx_to_hw(
>  		dc->hwseq->funcs.setup_hpo_hw_control(dc->hwseq, is_hpo_acquired);
>  	}
>
> -	for (i = 0; i < dc->res_pool->pipe_count; i++) {
> +	for (n = 0; n < dc->res_pool->pipe_count; n++) {
>  		struct pipe_ctx *pipe_ctx_old =
> -					&dc->current_state->res_ctx.pipe_ctx[i];
> -		struct pipe_ctx *pipe_ctx = &context->res_ctx.pipe_ctx[i];
> +			&dc->current_state->res_ctx.pipe_ctx[enable_order[n]];
> +		struct pipe_ctx *pipe_ctx = &context->res_ctx.pipe_ctx[enable_order[n]];
> +
> +		i = enable_order[n];
>
>  		if (pipe_ctx->stream == NULL)
>  			continue;
> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> index b4546f93a..9b69a8013 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
> @@ -1205,7 +1205,11 @@ static bool detect_link_and_local_sink(struct dc_link *link,
>  				if (!link->dpcd_caps.set_power_state_capable_edp)
>  					link->wa_flags.dp_keep_receiver_powered = true;
>  			}
> +			if (dc->config.imac5K_support) {
> +				const uint8_t val = 1;
>
> +				core_link_write_dpcd(link, DP_APPLE_5K_TILE_MODE, &val, 1);
> +			}
>  			sink_caps.transaction_type = DDC_TRANSACTION_TYPE_I2C_OVER_AUX;
>  			sink_caps.signal = SIGNAL_TYPE_EDP;
>  			break;
> @@ -1634,6 +1638,15 @@ bool link_detect(struct dc_link *link, enum dc_detect_reason reason)
>  	bool is_delegated_to_mst_top_mgr = false;
>  	enum dc_connection_type pre_link_type = link->type;
>
> +	if (link->local_sink &&
> +			link->dc->config.imac5K_support &&
> +			link->local_sink->link->link_index == 1)
> +		return false;
> +
> +	if (reason == DETECT_REASON_BOOT && link->dc->config.imac5K_support &&
> +	    link->link_index == 1)
> +		msleep(100);
> +
>  	is_local_sink_detect_success = detect_link_and_local_sink(link, reason);
>
>  	if (is_local_sink_detect_success && link->local_sink) {
> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_dpms.c b/drivers/gpu/drm/amd/display/dc/link/link_dpms.c
> index 2aeb9a0e6..3d7d1ddc4 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/link_dpms.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/link_dpms.c
> @@ -2084,6 +2084,9 @@ static enum dc_status enable_link_dp(struct dc_state *state,
>  			!link->dc->config.enable_dpia_pre_training)
>  		do_fallback = true;
>
> +	if (link->dc->config.imac5K_support && link->link_index == 1)
> +		msleep(100);
> +
>  	/*
>  	 * Temporary w/a to get DP2.0 link rates to work with SST.
>  	 * TODO DP2.0 - Workaround: Remove w/a if and when the issue is resolved.
> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_phy.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_phy.c
> index 49521ac4b..e7ce8e903 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_phy.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_phy.c
> @@ -53,6 +53,11 @@ void dpcd_write_rx_power_ctrl(struct dc_link *link, bool on)
>  	core_link_write_dpcd(link, DP_SET_POWER, &state,
>  						 sizeof(state));
>
> +	if (on && link->dc->config.imac5K_support &&
> +	    link->connector_signal == SIGNAL_TYPE_EDP) {
> +		state = 1;
> +		core_link_write_dpcd(link, DP_APPLE_5K_TILE_MODE, &state, sizeof(state));
> +	}
>  }
>
>  void dp_enable_link_phy(
> diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c
> index 3be36d106..0618333bb 100644
> --- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c
> +++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_training.c
> @@ -1540,8 +1540,16 @@ static enum link_training_result dp_transition_to_video_idle(
>  		 */
>  		if (link->connector_signal != SIGNAL_TYPE_EDP && status == LINK_TRAINING_SUCCESS) {
>  			msleep(5);
> -			if (!link->skip_fallback_on_link_loss)
> +			if (link->dc->config.imac5K_support && link->link_index == 1) {
> +				/* The 5K tile link only has to answer AUX */
> +				uint8_t lanes;
> +
> +				if (core_link_read_dpcd(link, DP_LANE0_1_STATUS,
> +							&lanes, 1) != DC_OK)
> +					status = LINK_TRAINING_LINK_LOSS;
> +			} else if (!link->skip_fallback_on_link_loss) {
>  				status = dp_check_link_loss_status(link, lt_settings);
> +			}
>  		}
>  		return status;
>  	}
> --
> 2.55.0
