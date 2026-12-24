Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C79C606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQ8MF0Ok
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3E2310F2E5;
	Thu, 24 Dec 2026 06:17:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 025B010F233
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:17:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B72643584;
 Thu, 24 Dec 2026 06:17:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07E861F000DA;
 Thu, 24 Dec 2026 06:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093064;
 bh=zwG9Zs/b4W36ry7BzlOhsAifuPdFBbE4ORUZFTRUc8c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JQ8MF0OkyoF4+1y67sDLyf03xeTh25pP7d2eUJlRWAS1k+FyPiHCWvWNg5J5ioFVu
 qZnlqu2v3gvG6IwKZAvaFdblyremSTo8ySAB6/F9u9BQc7MyIVFDG9i4ASIKcTbV9z
 kwceR+3jWznvNmHUVnZ0jLLcLoYKV9zzhg07w6pb8XVEozB1PA5n1dEZCCZBErhJHc
 RixUGPtAhhWk5iJ1/fgnKhaNehuphYYTo125LV3y0I7CXBXMuBurJ39xURLHPs2Bkv
 h9JoHx8Ttl4Bi+Ar0NPwutpzbJ/miZhBhF7W3jAHVcBiWO7lrgkSQCTdDvOMSC01fG
 5/xn5JgnYvfqw==
Message-ID: <sashiko-outbox-286925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/25] drm/msm/dcp: Add HFI DSI and panel commands
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-11-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-11-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:17:43 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] drm/msm/dcp: dcp_hfi_dcs_transfer() returns tx_len instead of
  rx_len on read
- [High] drm/msm/dcp: stack UAF on timeout in dcp_hfi_send_sync_on_vq()
- [High] drm/msm/dcp: off-by-one DSC chroma_format and color_space enums
- [High] drm/msm/dcp: stack use-after-free on timeout in
  dcp_hfi_dsi_wait()
- [Medium] drm/msm/dcp: dcp_hfi_dcs_transfer() rejects 0-parameter
  generic DSI transfers
- [Medium] drm/msm/dcp: dcp_hfi_dsi_configure() hardcodes 8-bit mode for
  10-bit panels
- [Medium] drm/msm/dcp: hardcoded 8-bit operating mode for 10-bit panels
- [Medium] drm/msm/dcp: DMA double-fetch TOCTOU in HFI response
  unpacking
- [Low] drm/msm/dcp: dcp_hfi_dsi_configure() ignores cfg->dma_sched_line
- [Low] drm/msm/dcp: struct dcp_dsi_hfi_config kernel-doc omits all
  struct members
- [Low] drm/msm/dcp: unchecked pending removal of comp3 on header A
  failure
--

commit c41fed57eb29ed2947d5163a0a788f4c88414c87
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI DSI and panel commands

This commit adds HFI command helpers for DSI mode validation, display
session power transitions, panel initialization, and DCS transfers.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dsi_config.h b/drivers/gpu/drm/m=
sm/dcp/dcp_dsi_config.h
> new file mode 100644
> index 0000000000000..cfd822fd2fc86
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dsi_config.h
> @@ -0,0 +1,72 @@

[ ... ]

> +/**
> + * struct dcp_dsi_hfi_config - DSI configuration passed to HFI.
> + *
> + * This contains the DSI output configuration plus mode-dependent values
> + * assembled before the HFI configuration commands are sent.
> + */
> +struct dcp_dsi_hfi_config {

[Severity: Low]
This opens a kernel-doc comment with /** without documenting any of the
struct members, which triggers scripts/kernel-doc warnings on W=3D1 and
htmldocs builds.  Either document the members or use a regular /* comment.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c b/drivers/gpu/drm/msm/=
dcp/dcp_hfi_dsi.c
> new file mode 100644
> index 0000000000000..2f8aaca6f3470
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c
> @@ -0,0 +1,166 @@

[ ... ]

> +int dcp_hfi_display_mode_validate(struct dcp_hfi *hfi, u32 session_id,
> +				  const struct drm_display_mode *mode, u64 clk_rate_hz)
> +{
> +	struct hfi_display_mode_info info;
> +	int ret;
> +
> +	dcp_hfi_fill_mode_info(&info, mode);
> +	info.clk_rate_hz_lo =3D lower_32_bits(clk_rate_hz);
> +	info.clk_rate_hz_hi =3D upper_32_bits(clk_rate_hz);
> +	dcp_hfi_dump_mode_info(hfi, "HFI MODE_VALIDATE", session_id, &info);
> +
> +	ret =3D dcp_hfi_send_sync(hfi,
> +				HFI_COMMAND_DISPLAY_MODE_VALIDATE,
> +				HFI_CMD_BUFF_DISPLAY, session_id,
> +				HFI_PAYLOAD_U32_ARRAY,
> +				&info, sizeof(info),
> +				HFI_TX_FLAGS_RESPONSE_REQUIRED |
> +				HFI_TX_FLAGS_NON_DISCARDABLE,
> +				NULL, 0,
> +				DCP_HFI_TIMEOUT_MODE_MS);

[Severity: High]
Can a timeout in dcp_hfi_send_sync() cause a stack use-after-free in
dcp_hfi_complete_pending()?

All of the new synchronous helpers here and dcp_hfi_dcs_transfer() call
dcp_hfi_send_sync() -> dcp_hfi_send_sync_on_vq() (from commit "drm/msm/dcp:
Add HFI VirtIO transport"), which allocates comp on the stack and relies on
hfi->resp_drain_lock on timeout.  However, dcp_hfi_resp_work() drops
resp_drain_lock right after virtqueue_get_buf() and before calling
dcp_hfi_complete_pending(), which erases comp under pending_lock and then
writes to comp with no lock held:

CPU0                                CPU1
dcp_hfi_send_sync_on_vq()           dcp_hfi_resp_work()
  wait_for_completion_timeout()       spin_unlock_irqrestore(resp_drain_loc=
k)
                                      dcp_hfi_complete_pending()
                                        comp =3D dcp_hfi_pending_find()
  (times out)
  spin_lock_irqsave(resp_drain_lock)
  dcp_hfi_pending_find() -> NULL
  spin_unlock_irqrestore(...)
  return -ETIMEDOUT (comp popped)
                                        comp->status =3D status; <-- UAF
                                        complete(&comp->done); <-- UAF

Because the NULL return from dcp_hfi_pending_find() is ignored, the stack
frame unwinds while CPU1 still writes to comp->status, comp->resp_data, and
comp->done.  Holding hfi->pending_lock across completing comp (or waiting
for completion when dcp_hfi_pending_find() returns NULL) would prevent this.

[Severity: Medium]
Can concurrent DMA mutation of a VirtIO response buffer cause out-of-bounds
reads when unpacking responses to these HFI commands?

In commit "drm/msm/dcp: Add HFI VirtIO transport" and commit "drm/msm/dcp:
Add HFI packet helpers", dcp_hfi_resp_work() passes the live coherent DMA
buffer buf->data directly to hfi_unpacker_get_packet_info() without copying
it into private kernel memory:

drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c:hfi_sanitize_cmd_buff() {
	packet_size =3D GET_PACKET_SIZE(packet->payload_info);
	if (packet_size < sizeof(*packet) ||
	    packet_size > hdr_size - total_pkt_size)
		return -EINVAL;

	total_pkt_size +=3D packet_size;
	packet =3D hfi_packet_next(packet);
}

hfi_packet_next() re-reads packet->payload_info instead of advancing by
packet_size, and hfi_unpacker_get_packet_info() then walks the DMA buffer
again via hfi_packet_at() and re-reads packet->payload_info to compute
packet_size - sizeof(*packet).  A faulty or non-conforming VirtIO host
modifying payload_info between reads can advance past the 4 KiB buffer or
underflow payload_size.  Snapshotting the response buffer before parsing
would avoid the double fetch.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c b/drivers/gpu/d=
rm/msm/dcp/dcp_hfi_dsi_config.c
> new file mode 100644
> index 0000000000000..2812ba0c0ceb1
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c
> @@ -0,0 +1,633 @@

[ ... ]

> +static bool dcp_hfi_dsi_wait(struct dcp_hfi *hfi,
> +			     struct dcp_hfi_completion *comp)
> +{
> +	unsigned long flags;
> +
> +	if (wait_for_completion_timeout(&comp->done,
> +					msecs_to_jiffies(DCP_HFI_TIMEOUT_DISPLAY_MS)))
> +		return false;
> +
> +	/* Serialize removal with response dispatch before the stack object die=
s. */
> +	spin_lock_irqsave(&hfi->resp_drain_lock, flags);
> +	dcp_hfi_pending_find(hfi, comp->packet_id);
> +	spin_unlock_irqrestore(&hfi->resp_drain_lock, flags);
> +	return true;
> +}

[Severity: High]
Does dcp_hfi_dsi_wait() have a stack use-after-free when a firmware
response races with the timeout?

dcp_hfi_dsi_configure() allocates comp1, comp2, and comp3 on the stack and
returns -ETIMEDOUT as soon as dcp_hfi_dsi_wait() returns true.  As in
dcp_hfi_send_sync_on_vq(), dcp_hfi_resp_work() drops hfi->resp_drain_lock
before calling dcp_hfi_complete_pending(), which removes comp under
pending_lock and then writes comp->status and calls complete(&comp->done)
unlocked:

CPU0                                CPU1
dcp_hfi_dsi_wait()                  dcp_hfi_resp_work()
  wait_for_completion_timeout()       spin_unlock_irqrestore(resp_drain_loc=
k)
                                      dcp_hfi_complete_pending()
                                        comp =3D dcp_hfi_pending_find()
  (times out)
  spin_lock_irqsave(resp_drain_lock)
  dcp_hfi_pending_find() -> NULL
  spin_unlock_irqrestore(...)
  return true
dcp_hfi_dsi_configure() returns
  (comp1/2/3 popped off stack)
                                        comp->status =3D status; <-- UAF
                                        complete(&comp->done); <-- UAF

If dcp_hfi_pending_find() returns NULL, the completion is already claimed
and dcp_hfi_dsi_wait() must wait_for_completion(&comp->done) before
returning (or dcp_hfi_complete_pending() must hold pending_lock across
complete()).

[ ... ]

> +	num_props++;
> +	p +=3D HFI_PACK(p, HFI_PROPERTY_PANEL_OPERATING_MODE,
> +		       is_cmd_mode ? HFI_PANEL_CMD_MODE_8_BIT :
> +		       HFI_PANEL_VIDEO_MODE_8_BIT);

[Severity: Medium]
Should HFI_PROPERTY_PANEL_OPERATING_MODE select the 10-bit mode constants
for 10-bit panels?

enum hfi_panel_modes defines HFI_PANEL_VIDEO_MODE_10_BIT and
HFI_PANEL_CMD_MODE_10_BIT, and dcp_bpp_to_hfi() handles 30 bpp while DSC
can configure 10 bits per component.  Hardcoding the 8-bit modes sends
firmware an inconsistent bit depth for 10-bit panels.

[Severity: Medium]
Does hardcoding HFI_PANEL_CMD_MODE_8_BIT and HFI_PANEL_VIDEO_MODE_8_BIT
here mismatch HFI_PANEL_BPP_30 and 10-bpc DSC configurations?

dcp_bpp_to_hfi() maps 30 bpp (MIPI_DSI_FMT_RGB101010) to HFI_PANEL_BPP_30
and HFI_PROPERTY_PANEL_COMPRESSION_DATA forwards
cfg->dsc->bits_per_component directly, while enum hfi_panel_modes provides
HFI_PANEL_VIDEO_MODE_10_BIT and HFI_PANEL_CMD_MODE_10_BIT.  Pairing 30 bpp
or 10-bpc DSC with an 8-bit operating mode can cause firmware to reject
panel initialization or misconfigure color depth.

[ ... ]

> +	num_props++;
> +	p +=3D HFI_PACK(p, HFI_PROPERTY_PANEL_DMA_SCHEDULE_WINDOW, dma_win);
> +	payload[0] =3D num_props;

[Severity: Low]
Is cfg->dma_sched_line intentionally omitted here?

struct dcp_dsi_hfi_config exposes dma_sched_line alongside dma_sched_window
and hfi_properties_panel.h defines HFI_PROPERTY_PANEL_DMA_SCHEDULE_LINE,
but cfg->dma_sched_line is never read or packed anywhere in the driver.

[ ... ]

> +	if (cfg->dsc) {
> +		u32 chroma_format =3D 0;
> +		u32 color_space =3D 0;
> +
> +		if (cfg->dsc->native_422)
> +			chroma_format =3D 1;
> +		else if (cfg->dsc->native_420)
> +			chroma_format =3D 2;
> +		if (cfg->dsc->native_422 || cfg->dsc->native_420)
> +			color_space =3D 1;

[Severity: High]
Are chroma_format and color_space off by one here?

In drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h, both enums are 1-based:

enum hfi_panel_chroma_format_type {
	HFI_PANEL_CHROMA_FORMAT_444     =3D 1,
	HFI_PANEL_CHROMA_FORMAT_422     =3D 2,
	HFI_PANEL_CHROMA_FORMAT_420     =3D 3,
};

enum hfi_panel_color_space_type {
	HFI_PANEL_COLOR_SPACE_RGB     =3D 1,
	HFI_PANEL_COLOR_SPACE_YUV     =3D 2,
};

Sending 0/1/2 and 0/1 causes standard RGB 4:4:4 DSC to send undefined 0
values, and YUV 4:2:2 / 4:2:0 to send RGB 4:4:4 / 4:2:2 instead.  Using the
HFI_PANEL_CHROMA_FORMAT_* and HFI_PANEL_COLOR_SPACE_* constants directly
would fix this.

[ ... ]

> +	ret =3D dcp_hfi_pending_add(hfi, &comp3);
> +	if (ret) {
> +		dev_err(hfi->dev,
> +			"dsi%u: PANEL_INIT: failed to register GENERIC_CAPS completion: %d\n",
> +			dsi_idx, ret);
> +		goto err_free_both;
> +	}
> +
> +	ret =3D dcp_hfi_send_cmd_async(hfi, buf1,
> +				     hfi_get_header_size(&hdl1), &comp1);
> +	if (ret) {
> +		dev_err(hfi->dev,
> +			"dsi%u: PANEL_INIT caps/generic (header A) failed\n",
> +			dsi_idx);
> +		dcp_hfi_pending_find(hfi, packet_id3);
> +		dcp_hfi_buf_free(hfi, buf2);
> +		return ret;
> +	}

[Severity: Low]
On header A submission failure, does ignoring the return value of
dcp_hfi_pending_find(hfi, packet_id3) risk a stack use-after-free on comp3?

Because comp3 is published in hfi->pending_xa before
dcp_hfi_send_cmd_async() runs, an unsolicited or stale response matching
packet_id3 could be claimed by dcp_hfi_complete_pending() before this error
path runs.  Since dcp_hfi_complete_pending() writes comp3.status and calls
complete(&comp3.done) after dropping pending_lock, returning without
checking for NULL leaves comp3 popped off the stack while it is still being
completed.

[ ... ]

> +ssize_t dcp_hfi_dcs_transfer(struct dcp_hfi *hfi, u32 session_id,
> +			     const struct mipi_dsi_msg *msg,
> +			     void *tx_buf, dma_addr_t tx_iova,
> +			     void *rx_buf, dma_addr_t rx_iova,
> +			     u32 post_wait_ms, u32 ctrl_idx)
> +{
> +	struct hfi_dsi_cmd_desc cmd_desc =3D {};
> +	static atomic_t seq_no =3D ATOMIC_INIT(0);
> +	int ret;
> +
> +	if (!msg || !msg->tx_buf || !msg->tx_len)
> +		return -EINVAL;

[Severity: Medium]
Does rejecting !msg->tx_buf || !msg->tx_len break 0-parameter MIPI DSI
generic transfers?

mipi_dsi_generic_write() with size =3D=3D 0 and mipi_dsi_generic_read() with
num_params =3D=3D 0 construct valid MIPI_DSI_GENERIC_SHORT_WRITE_0_PARAM and
MIPI_DSI_GENERIC_READ_REQUEST_0_PARAM messages with tx_len =3D=3D 0, which =
this
check rejects with -EINVAL.  Only requiring msg->tx_buf when msg->tx_len > 0
would allow those transfers.

[ ... ]

> +	if (msg->rx_len > 0)
> +		memcpy(msg->rx_buf, rx_buf, msg->rx_len);
> +
> +	return msg->tx_len;
> +}

[Severity: High]
Should dcp_hfi_dcs_transfer() return msg->rx_len when msg->rx_len > 0?

struct mipi_dsi_host_ops.transfer() is documented to return the number of
bytes received for read packets.  Returning msg->tx_len makes multi-byte
mipi_dsi_dcs_read() calls (where tx_len is 1) look like short reads, and
over-reports the received length when tx_len > rx_len.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D11
