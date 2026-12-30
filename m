Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894E6606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBw1GPjZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0119B10E274;
	Wed, 30 Dec 2026 06:31:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D607310E274
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:31:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5B35C61238;
 Wed, 30 Dec 2026 06:31:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7751F000DA;
 Wed, 30 Dec 2026 06:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612273;
 bh=WVh12gJQBvfZak026weu+zYkNA4dk+PE0OARDOVFBfI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gBw1GPjZE4URXEWpiPF7ANwGN+09r+16gtbTwiKeRHvDJHL4AhnzegBj4UO2os8q2
 EzIOFNKJdCSZJmnwLMBbC9rb2Ij+BIkQeGg7Nw637e0TNr2q9Ih5jX6rYj5KfHwwkE
 NALEgprKFzpyYweGMSTvWBLiXpT9kv8LP1nYwZ16WgIttZDOpNqAnRM6vOO2uHSEN6
 pMaUscBjFEPjkz4I9guH913VfxnadGIaYmH89yOJAjyYSYXwdB2w/sXOPBgszkSy+n
 K0F7PWqdDVbYh5wV6k2VozK5ICwYPU+o+eWtlMzktZeKUZ+bUvH5jEjAtYOsILDFcA
 z+NEa8pTWchag==
Message-ID: <sashiko-outbox-292357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/25] drm/msm/dcp: Add generic HFI display commands
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-10-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-10-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:31:12 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm/msm/dcp: unaligned u32 access to device_buf in
  dcp_hfi_parse_kv_buf()
- [Medium] drm/msm/dcp: ignored KV parse errors in
  dcp_hfi_get_capabilities()
- [Medium] drm/msm/dcp: synchronous HFI round-trip on per-frame plane
  disable
- [Low] drm/msm/dcp: dcp_hfi_parse_init_caps_kv() clamps truncated index
  arrays
- [Low] drm/msm/dcp: dcp_hfi_parse_init_caps_kv() under-advances
  DSI_INDICES
- [Low] drm/msm/dcp: dcp_hfi_get_capabilities() lacks upper bound on
  num_displays
- [Low] drm/msm/dcp: dcp_hfi_get_capabilities() stacks full completion
  timeouts
- [Low] drm/msm/dcp: missing 4-byte alignment check in
  hfi_sanitize_cmd_buff()
--

commit 1fc1922d6221c59d24a20b49795431b0dd9eac14
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add generic HFI display commands

This patch adds HFI command helpers for DCP device initialization,
capability parsing, CRTC properties, plane submission/disable, and
display frame commits.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c b/drivers/gpu/drm/msm/=
dcp/dcp_hfi_kms.c
> new file mode 100644
> index 0000000000000..2b1926c86e7b9
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c

[ ... ]

> +	ret =3D dcp_hfi_send_sync(hfi,
> +				HFI_COMMAND_DEVICE_INIT,
> +				HFI_CMD_BUFF_DEVICE, 0,
> +				HFI_PAYLOAD_NONE, NULL, 0,
> +				HFI_TX_FLAGS_RESPONSE_REQUIRED |
> +				HFI_TX_FLAGS_NON_DISCARDABLE,
> +				NULL, 0,
> +				DCP_HFI_TIMEOUT_INIT_MS);

[Severity: Low]
Does hfi_sanitize_cmd_buff() in drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c
(added in commit "drm/msm/dcp: Add HFI packet helpers") need to check
IS_ALIGNED(packet_size, sizeof(u32)) before advancing to the next packet?

drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c:hfi_sanitize_cmd_buff() {
	...
		packet_size =3D GET_PACKET_SIZE(packet->payload_info);
		if (packet_size < sizeof(*packet) ||
		    packet_size > hdr_size - total_pkt_size)
			return -EINVAL;

		total_pkt_size +=3D packet_size;
		packet =3D hfi_packet_next(packet);
	...
}

Every incoming response on resp_vq is unpacked via dcp_hfi_resp_work() ->
hfi_unpacker_get_packet_info() -> hfi_sanitize_cmd_buff().  If firmware sen=
ds
a multi-packet response with a non-4-byte-aligned packet_size,
hfi_packet_next() produces a misaligned struct hfi_packet pointer, causing
misaligned u32 dereferences in hfi_sanitize_cmd_buff() and
hfi_unpacker_get_packet_info() (triggering CONFIG_UBSAN_ALIGNMENT splats or
strict-alignment faults) and passing a misaligned payload_ptr downstream.

[ ... ]

> +	case HFI_PROPERTY_DEVICE_INIT_VIG_INDICES:
> +	case HFI_PROPERTY_DEVICE_INIT_DMA_INDICES:
> +		count =3D min_t(u32, payload[0], max_words - 1);

[Severity: Low]
Should dcp_hfi_parse_init_caps_kv() reject payload[0] > max_words - 1 with
-EINVAL instead of clamping count to max_words - 1 here and in
HFI_PROPERTY_DEVICE_INIT_DSI_INDICES below?

Clamping silently accepts truncated index arrays and returns max_words, so
on an unsized property an over-declared payload[0] consumes all subsequent
KV properties in the buffer as pipe or DSI indices and exits with 0.

[ ... ]

> +	case HFI_PROPERTY_DEVICE_INIT_DSI_INDICES:
> +		count =3D min_t(u32, payload[0], DCP_MAX_BLOCKS);
> +		count =3D min_t(u32, count, max_words - 1);
> +		caps->dsi_count =3D count;
> +		for (i =3D 0; i < count; i++)
> +			caps->dsi_indices[i] =3D payload[1 + i];
> +		return count + 1;

[Severity: Low]
Can clamping count to DCP_MAX_BLOCKS before returning count + 1 desynchroni=
ze
the KV parser on an unsized HFI_PROPERTY_DEVICE_INIT_DSI_INDICES property?

When HFI_PROP_SZ(prop_key) is 0, dcp_hfi_parse_kv_buf() advances the cursor
by the returned consumed word count.  If payload[0] exceeds DCP_MAX_BLOCKS,
returning count + 1 leaves the next hfi_util_kv_parser_get_next() call
pointing at the trailing DSI index words and interprets them as new KV
property keys.  Returning the full wire count (as VIG_INDICES and DMA_INDIC=
ES
do) while storing at most DCP_MAX_BLOCKS entries avoids losing sync.

[ ... ]

> +static int dcp_hfi_parse_kv_buf(struct dcp_hfi *hfi, struct dcp_caps *ca=
ps,
> +				const u8 *buf, u32 buf_len)
> +{
> +	struct hfi_util_kv_parser kv_parser;
> +	u32 prop_key, *prop_payload, max_words, last_read;
> +	int consumed, ret;
> +
> +	ret =3D hfi_util_kv_parser_init(&kv_parser, buf_len, (u32 *)buf);

[Severity: Medium]
Does casting buf to u32 * cause unaligned 32-bit loads from
cache->device_buf on every probe?

drivers/gpu/drm/msm/dcp/dcp_hfi.h:struct dcp_hfi_caps_cache {
	...
	bool active;

	u8 device_buf[DCP_HFI_CAPS_BUF_SIZE];
	...
}

Because u8 device_buf[] immediately follows the 1-byte bool active with no
padding, offsetof(struct dcp_hfi_caps_cache, device_buf) is always 1 mod 4.
dcp_hfi_get_capabilities() passes cache->device_buf here, and
hfi_util_kv_parser_get_next() and dcp_hfi_parse_init_caps_kv() then perform
direct misaligned u32 loads on every capability word, triggering
CONFIG_UBSAN_ALIGNMENT splats and faults on strict-alignment configurations.
Aligning the capability buffers to 4 bytes (or using u32 arrays) avoids thi=
s.

[ ... ]

> +	if (!wait_for_completion_timeout(&cache->device_done,
> +					 msecs_to_jiffies(DCP_HFI_TIMEOUT_CAPS_MS))) {
> +		dev_err(hfi->dev,
> +			"DEVICE_INIT_DEVICE_CAPS timeout after %ums\n",
> +			DCP_HFI_TIMEOUT_CAPS_MS);
> +		ret =3D -ETIMEDOUT;
> +		goto out_free_cache;
> +	}
> +
> +	if (!wait_for_completion_timeout(&cache->display_done,
> +					 msecs_to_jiffies(DCP_HFI_TIMEOUT_CAPS_MS)))
> +		dev_warn(hfi->dev,
> +			 "DEVICE_INIT_DISPLAY_CAPS not received\n");
> +
> +	pipe_caps_timeout =3D !wait_for_completion_timeout(&cache->pipe_done,
> +						 msecs_to_jiffies(DCP_HFI_TIMEOUT_CAPS_MS));

[Severity: Low]
Should these three wait_for_completion_timeout() calls share a single
DCP_HFI_TIMEOUT_CAPS_MS deadline instead of resetting a fresh 1000 ms budget
for each wait?

All capability events are triggered by the single preceding DEVICE_INIT
command, and missing display_done or pipe_done is treated as non-fatal.
Because dcp_hfi_mark_pipe_caps_received() in dcp_hfi_core.c requires all six
bits in DCP_HFI_PIPE_CAPS_ALL (including unparsed COMMON_LAYER_CAPS and
DISPLAY_WB_CAPS) before completing pipe_done, omitted or empty optional
events stall probe for 1000 to 2000 ms (up to 3000 ms across all three
waits).

[ ... ]

> +	if (cache->display_len > 0)
> +		dcp_hfi_parse_kv_buf(hfi, caps, cache->display_buf,
> +				     cache->display_len);
> +	if (cache->vig_len > 0) {
> +		opt_ret =3D dcp_hfi_parse_kv_buf(hfi, caps, cache->vig_buf,
> +					       cache->vig_len);
> +		if (!opt_ret)
> +			dcp_hfi_log_pipe_ids(hfi->dev, "VIG_CAPS",
> +					     caps->vig_pipe_ids,
> +					     caps->num_vig_pipes);
> +	}

[Severity: Medium]
Should dcp_hfi_get_capabilities() check and log or propagate errors from
dcp_hfi_parse_kv_buf() for display_buf and the pipe capability buffers
(vig_buf, dma_buf, vig_r1_buf, and dma_r1_buf)?

dcp_hfi_parse_init_caps_kv() mutates caps in place before returning -EINVAL
on a mid-buffer error.  Discarding the return value for display_buf and
swallowing opt_ret for the pipe buffers silently returns 0 with partially
populated capabilities and no error log whenever the final non-zero checks
still pass from other buffers.

[ ... ]

> +	if (!caps->num_displays) {
> +		dev_err(hfi->dev, "invalid DCP caps: zero display count\n");
> +		ret =3D -EINVAL;
> +		goto out_free_cache;
> +	}

[Severity: Low]
Should dcp_hfi_get_capabilities() also reject caps->num_displays >
DCP_MAX_DISPLAYS?

dcp_hfi_parse_init_caps_kv() stores the raw firmware u32 into
caps->num_displays without an upper bound.  If firmware reports a value
greater than INT_MAX (such as 0xffffffff), downstream code converting
caps->num_displays to signed int via min_t(int, ...) (as in
dcp_dpu_setup_pipeline() later in the series) gets a negative max_crtc_coun=
t,
causing shift-by-negative undefined behavior in (1UL << max_crtc_count) and
leaving zero CRTCs initialized without an error.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c b/drivers/gpu/drm/ms=
m/dcp/dcp_hfi_plane.c
> new file mode 100644
> index 0000000000000..87848a17d5445
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c

[ ... ]

> +int dcp_hfi_plane_disable(struct dcp_hfi *hfi, u32 session_id, u32 pipe_=
idx)
> +{
> +	return dcp_hfi_set_display_property(hfi, session_id,
> +					    HFI_PROPERTY_DISPLAY_DETACH_LAYER,
> +					    pipe_idx);
> +}

[Severity: Medium]
Does dcp_hfi_plane_disable() need a synchronous HFI round-trip via
dcp_hfi_set_display_property()?

Every other per-frame display property and commit helper
(dcp_hfi_submit_prop_pkt(), dcp_hfi_crtc_set_*(), dcp_hfi_display_commit())
submits asynchronously on the FIFO cmd_vq.  Calling
dcp_hfi_set_display_property() here invokes dcp_hfi_send_sync(), blocking
the DRM atomic commit thread in wait_for_completion_timeout() on a full
VirtIO response IRQ and resp_work round-trip for every disabled plane and
risking missed vblank deadlines when compositors toggle cursor or overlay
planes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D10
