Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EA6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUNH4G06
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 498B510F154;
	Thu, 24 Dec 2026 06:18:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F06B210F2E7
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:18:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 65E2460F2F;
 Thu, 24 Dec 2026 06:18:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07771F000D9;
 Thu, 24 Dec 2026 06:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093086;
 bh=/uiyErGU5uYtEAGp8aDlLmIAGw9q9dP8wjP1ZMw5g7U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kUNH4G06eH3cnIjwt5dw5oYzBGIcJCoGOutwhd4p3mlo2mAUVSxWt+rtMJ59mFJ59
 s8RmEBaUCJyqQYB/vqbKzt3FXIWy5kAjlvCW58r5CNq2yfBPVxBBPxxhAeB5f8pyTy
 JHRAe2OhkmMoNIF/44m9i2kHpoPMNN2Kr+LuBRdR1t2PXATGohQ0rydMcdzpPkPu7X
 6qY+OgQ1UPYHrU02vpi6WTct0hTYYTlj4BdCuGu4mFTfSIlbu6Qjl8qAHfal470Slt
 svnRH0LoSy7oaJDQK0V/8IXNBch8psA2NhX4rE8cMSns2nfRQgYc/Ev3El8qi4jiY3
 XU9LnjqgWKqgQ==
Message-ID: <sashiko-outbox-286926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/25] drm/msm/dcp: Add HFI packet helpers
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-4-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-4-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:18:05 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] drm/msm/dcp: Kconfig =3Dy dependencies disable allmodconfig and
  modular builds
- [Medium] drm/msm/dcp: TOCTOU double-fetch of wire fields in
  hfi_unpacker.c
- [Medium] drm/msm/dcp: display driver remains coupled to VIRTIO_MMIO
  and QCOM_IPCC
- [Low] drm/msm/dcp: Kconfig help text contradicts DT bindings and
  default y
- [Low] drm/msm/dcp: HFI_PACKET_SIZE_MAX 20-bit mask contradicts 21-bit
  wire format
- [Low] drm/msm/dcp: hfi_sanitize_cmd_buff() misses 4-byte alignment
  check on packet_size
- [Low] drm/msm/dcp: HFI_PACK duplicates HFI_PACK_VERSION verbatim in
  hfi_packer.h
- [Low] drm/msm/dcp: missing 4-byte alignment check in
  hfi_sanitize_cmd_buff()
- [Low] drm/msm/dcp: missing little-endian types and conversions in HFI
  helpers
- [Low] drm/msm/dcp: O(N^2) packet traversal in
  hfi_unpacker_get_packet_info()
- [Low] drm/msm/dcp: unused HFI_VAL_L32/H32 macros duplicate wordpart
  helpers
- [Low] drm/msm/dcp: unreachable bounds check in
  hfi_util_kv_parser_get_next()
--

commit 13d7b12c6b5fe6aaf64d763512eb48a96f36e2e3
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI packet helpers

This commit adds the DRM_MSM_DCP Kconfig option and implements HFI packet
definitions, packing and unpacking helpers, and key/value parsing utilities
for communicating with Qualcomm DCP firmware.

> diff --git a/drivers/gpu/drm/msm/Kconfig b/drivers/gpu/drm/msm/Kconfig
> index ed1c4775d1e92..4d678a8074fc8 100644
> --- a/drivers/gpu/drm/msm/Kconfig
> +++ b/drivers/gpu/drm/msm/Kconfig
> @@ -114,6 +114,31 @@ config DRM_MSM_DPU
>  	  the MSM DRM driver. It is the display controller found in devices
>  	  using e.g. SDM845 and newer platforms.
> =20
> +config DRM_MSM_DCP
> +	bool "Enable DCP firmware-delegated display support in MSM DRM driver"
> +	depends on DRM_MSM
> +	depends on VIRTIO_MMIO=3Dy && QCOM_IPCC=3Dy

[Severity: Medium]
Does forcing VIRTIO_MMIO=3Dy and QCOM_IPCC=3Dy disable DRM_MSM_DCP under
allmodconfig and modular builds?

Both VIRTIO_MMIO and QCOM_IPCC are tristate, so allmodconfig sets them and
DRM_MSM to m, causing DRM_MSM_DCP to evaluate to n and skipping compile
coverage of drivers/gpu/drm/msm/dcp/.  Allowing modular dependencies when
DRM_MSM=3Dm (as ROCKCHIP_CDN_DP does with EXTCON=3Dy || (EXTCON=3Dm &&
DRM_ROCKCHIP=3Dm)) would fix this.

[Severity: Medium]
As reported by Dmitry Baryshkov on v2 [1], should the DCP display driver
avoid depending on VIRTIO_MMIO and QCOM_IPCC altogether?

Keeping the IPCC and VirtIO MMIO host coupled into DRM_MSM_DCP prevents the
VirtIO display driver from working over standalone virtio-mmio or virtio-pci
(such as VM passthrough).  Later patches in this series keep dcp_power.c
under DRM_MSM_DCP and have dcp_virtio_probe() and dcp_power_get_from_vdev()
require a virtio,device34 OF node whose grandparent is the qcom,dcp-power
platform device, failing probe with -ENODEV or -EPROBE_DEFER otherwise.

> +	select DRM_MSM_KMS
> +	select DRM_BRIDGE_CONNECTOR
> +	select DRM_MIPI_DSI
> +	select DRM_DISPLAY_DSC_HELPER
> +	default y
> +	help
> +	  Compile in support for the DCP (Display Coprocessor) firmware-delegat=
ed
> +	  display architecture in the MSM DRM driver.
> +
> +	  DCP is used on Hawi (qcom,hawi) SoC where all display hardware is
> +	  owned by a separate Display Coprocessor firmware. The host AP
> +	  communicates with DCP via two interfaces:
> +	    - IPCC SMP2P mailbox: power notifications and response wakeups
> +	    - HFI over VirtIO MMIO: display command/response exchange
> +
> +	  DPU and bridge nodes in the Device Tree are topology-only (no
> +	  compatible string, no reg). The driver detects them by node name
> +	  prefix using of_node_name_prefix().
> +
> +	  If unsure, say N.

[Severity: Low]
Does the help text here contradict the DT bindings and the default y
setting?

qcom,dcp-power.yaml and dcp_power.c use a direct IPCC mailbox channel and
interrupt rather than SMP2P.  qcom,dcp.yaml requires
compatible =3D "virtio,device34", reg on interface@N and dsi@N children, and
OF graph ports rather than topology-only nodes matched by name prefix.
Also, "If unsure, say N." conflicts with default y, and select
DRM_BRIDGE_CONNECTOR is already implied by select DRM_MSM_KMS.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_pack_unpack_common.h b/drive=
rs/gpu/drm/msm/dcp/hfi/hfi_pack_unpack_common.h
> new file mode 100644
> index 0000000000000..b767e6ee8e405
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_pack_unpack_common.h
> @@ -0,0 +1,79 @@

[ ... ]

> +/* Header size field width. */
> +#define HFI_HEADER_SIZE_MAX                                   0x00ffffff
> +/* Packet size field width. */
> +#define HFI_PACKET_SIZE_MAX                                   0x000fffff
> +
> +#define HFI_HEADER_CMD_BUFF_TYPE_START_BIT                              =
     24
> +#define HFI_PACKET_PAYLOAD_TYPE_START_BIT                               =
 21
> +
> +#define GET_HEADER_SIZE(data)           \
> +	((data) & ((1 << HFI_HEADER_CMD_BUFF_TYPE_START_BIT) - 1))
> +#define GET_HEADER_CMD_BUFF_TYPE(data)         \
> +	((data) >> HFI_HEADER_CMD_BUFF_TYPE_START_BIT)
> +#define GET_PACKET_SIZE(data)           \
> +	((data) & ((1 << HFI_PACKET_PAYLOAD_TYPE_START_BIT) - 1))

[Severity: Low]
Should HFI_PACKET_SIZE_MAX be 0x001fffff rather than 0x000fffff?

struct hfi_packet documents payload_info size as bits [20:0] (21 bits) and
GET_PACKET_SIZE() masks with (1 << 21) - 1, so the 20-bit constant causes
hfi_create_packet() to reject packets between 0x00100000 and 0x001fffff
bytes.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_packer.h b/drivers/gpu/drm/m=
sm/dcp/hfi/hfi_packer.h
> new file mode 100644
> index 0000000000000..460c11c724162
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_packer.h
> @@ -0,0 +1,65 @@

[ ... ]

> +/* Pack a version-zero property and return its serialized word count. */
> +#define HFI_PACK(payload, property_id, ...) \
> +({ \
> +	const u32 __hfi_values[] =3D { __VA_ARGS__ }; \
> +	u32 *__hfi_payload =3D (payload); \
> +	u32 __hfi_count =3D ARRAY_SIZE(__hfi_values); \
> +\
> +	*__hfi_payload++ =3D HFI_PACK_KEY(property_id, 0, __hfi_count); \
> +	memcpy(__hfi_payload, __hfi_values, sizeof(__hfi_values)); \
> +	__hfi_count + 1; \
> +})
> +
> +/* Pack a property with an explicitly selected protocol version. */
> +#define HFI_PACK_VERSION(payload, property_id, version, ...) \
> +({ \
> +	const u32 __hfi_values[] =3D { __VA_ARGS__ }; \
> +	u32 *__hfi_payload =3D (payload); \
> +	u32 __hfi_count =3D ARRAY_SIZE(__hfi_values); \
> +\
> +	*__hfi_payload++ =3D HFI_PACK_KEY(property_id, version, __hfi_count); \
> +	memcpy(__hfi_payload, __hfi_values, sizeof(__hfi_values)); \
> +	__hfi_count + 1; \
> +})

[Severity: Low]
Can HFI_PACK() forward to HFI_PACK_VERSION(payload, property_id, 0,
__VA_ARGS__) instead of duplicating the macro body verbatim?

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_packet.h b/drivers/gpu/drm/m=
sm/dcp/hfi/hfi_packet.h
> new file mode 100644
> index 0000000000000..80c6b2b64cfd6
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_packet.h
> @@ -0,0 +1,76 @@

[ ... ]

> +/* HFI header: size [23:0], command-buffer type [31:24]. */
> +struct hfi_header {
> +	u32 cmd_buff_info;
> +	u16 device_id;
> +	u16 object_id;
> +	u32 timestamp_hi;
> +	u32 timestamp_lo;
> +	u32 header_id;
> +	u32 reserved[2];
> +	u32 num_packets;
> +};

[Severity: Low]
Should these wire-format HFI structures use __le32/__le16 with explicit
little-endian conversions?

struct hfi_header, struct hfi_packet, and the shared DMA descriptors in
hfi_defs_common.h use host-endian u32/u16 fields, and hfi_packer.c,
hfi_unpacker.c, and hfi_utils.c perform raw host-endian loads, stores, and
arithmetic (such as hdr->cmd_buff_info +=3D pkt_size).  Because DRM_MSM_DCP
does not depend on !CPU_BIG_ENDIAN and DCP negotiates VIRTIO_F_VERSION_1
(little-endian), big-endian kernels will byte-swap every HFI command and
response.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c b/drivers/gpu/drm=
/msm/dcp/hfi/hfi_unpacker.c
> new file mode 100644
> index 0000000000000..e5b1a1c48b014
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c
> @@ -0,0 +1,157 @@

[ ... ]

> +	packet =3D hfi_packet_first(hdr);
> +	for (i =3D 0; i < hdr->num_packets; i++) {
> +		if (total_pkt_size > hdr_size - sizeof(*packet))
> +			return -EINVAL;
> +
> +		packet_size =3D GET_PACKET_SIZE(packet->payload_info);
> +		if (packet_size < sizeof(*packet) ||
> +		    packet_size > hdr_size - total_pkt_size)
> +			return -EINVAL;
> +
> +		total_pkt_size +=3D packet_size;
> +		packet =3D hfi_packet_next(packet);
> +	}

[Severity: Low]
Can a non-4-byte-aligned packet_size in a firmware response misalign
subsequent struct hfi_packet pointers here?

struct hfi_packet is not __packed, so if an earlier packet in a multi-packet
response has a packet_size that is not a multiple of sizeof(u32),
hfi_packet_next() advances to an unaligned address and triggers misaligned
u32 loads (UBSAN alignment warnings or faults on strict-alignment targets).
Checking IS_ALIGNED(packet_size, sizeof(u32)) here would prevent that.

[ ... ]

> +	hdr =3D cmd_buf_hdl->cmd_buffer;
> +	if (GET_HEADER_SIZE(hdr->cmd_buff_info) > cmd_buf_hdl->size ||
> +	    packet_num > hdr->num_packets || hfi_sanitize_cmd_buff(hdr))
> +		return -EINVAL;
> +
> +	packet =3D hfi_packet_at(hdr, packet_num);
> +	packet_size =3D GET_PACKET_SIZE(packet->payload_info);
> +	packet_info->cmd =3D packet->cmd;
> +	packet_info->flags =3D packet->flags;
> +	packet_info->id =3D packet->id;
> +	packet_info->packet_id =3D packet->packet_id;
> +	packet_info->payload_type =3D GET_PACKET_PAYLOAD_TYPE(packet->payload_i=
nfo);
> +	packet_info->payload_size =3D packet_size - sizeof(*packet);
> +	packet_info->payload_ptr =3D packet_info->payload_size ?
> +		(void *)(packet + 1) : NULL;

[Severity: Medium]
Can concurrent DMA writes to the shared response buffer cause out-of-bounds
reads or payload_size underflow here?

dcp_hfi_resp_work() passes dma_alloc_coherent() buffers directly to
hfi_unpacker_get_packet_info() without copying them to private memory.  Wire
fields are fetched multiple times between validation and use:

CPU0                                  DCP firmware (DMA)
hfi_unpacker_get_packet_info()
  hfi_sanitize_cmd_buff(hdr)
    validates packet->payload_info
                                      shrinks packet->payload_info
                                        below sizeof(*packet)
  packet =3D hfi_packet_at(...)
  packet_size =3D GET_PACKET_SIZE(...)
  payload_size =3D packet_size -
                 sizeof(*packet)      <-- u32 underflow (~4 GiB)

Similarly, hfi_sanitize_cmd_buff() re-reads hdr->cmd_buff_info without
re-checking cmd_buf_hdl->size and advances via hfi_packet_next() instead of
the validated local packet_size, and hfi_unpacker_get_kv_pairs()
double-fetches *kv_pairs_key between bounds checking and storing
kv_pairs[i].key.  Reading each wire field once via READ_ONCE() and locating
the packet during a single bounds-checked pass would close these windows.

[Severity: Low]
Does calling hfi_sanitize_cmd_buff() and hfi_packet_at() on every lookup
cause O(N^2) packet-header reads over non-cacheable DMA memory?

dcp_hfi_resp_work() calls hfi_unpacker_get_packet_info() sequentially for
packets 1..num_packets on dma_alloc_coherent() buffers, rescanning the
entire command buffer on each packet.  Validating the buffer once and
advancing a sequential cursor in O(1) per packet would avoid the redundant
uncached reads.

[ ... ]

> +int hfi_unpacker_get_kv_pairs_count(struct hfi_cmd_buff_hdl *cmd_buf_hdl,
> +				    struct hfi_packet_info *packet_info,
> +				    u32 kv_payload_offset, u32 *num_props)
> +{
> +	if (!cmd_buf_hdl || !cmd_buf_hdl->cmd_buffer || !packet_info ||
> +	    !packet_info->payload_ptr || !num_props ||
> +	    kv_payload_offset > packet_info->payload_size ||
> +	    !IS_ALIGNED(kv_payload_offset, sizeof(u32)) ||
> +	    packet_info->payload_size - kv_payload_offset < sizeof(u32))
> +		return -EINVAL;
> +
> +	*num_props =3D *(u32 *)((u8 *)packet_info->payload_ptr + kv_payload_off=
set);

[Severity: Low]
Does the IS_ALIGNED(kv_payload_offset, sizeof(u32)) check assume
packet_info->payload_ptr is already 4-byte aligned?

Because hfi_sanitize_cmd_buff() does not enforce IS_ALIGNED(packet_size,
sizeof(u32)), a preceding packet with an unaligned size makes
packet_info->payload_ptr unaligned, defeating this guard (and the matching
check in hfi_unpacker_get_kv_pairs()) and causing misaligned u32
dereferences here and in callers such as dcp_hfi_dispatch_frame_event().

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_utils.c b/drivers/gpu/drm/ms=
m/dcp/hfi/hfi_utils.c
> new file mode 100644
> index 0000000000000..71e720ffe3f0e
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_utils.c
> @@ -0,0 +1,62 @@

[ ... ]

> +	if (kv_parser->cur_offset > kv_parser->max_index ||
> +	    move > kv_parser->max_index - kv_parser->cur_offset)
> +		return -EINVAL;
> +
> +	kv_parser->cur_offset +=3D move;
> +	*hfi_prop  =3D 0;
> +	*payload   =3D NULL;
> +	*max_words =3D 0;
> +
> +	/* End of payload is a valid result. */
> +	if (kv_parser->cur_offset =3D=3D kv_parser->max_index)
> +		return 0;
> +
> +	if (kv_parser->cur_offset > kv_parser->max_index)
> +		return -EINVAL;

[Severity: Low]
Is the second check on kv_parser->cur_offset > kv_parser->max_index
unreachable?

The earlier check guarantees cur_offset + move <=3D max_index without u32
overflow, so this branch is dead code and can be removed.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_utils.h b/drivers/gpu/drm/ms=
m/dcp/hfi/hfi_utils.h
> new file mode 100644
> index 0000000000000..61fdc483ad476
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_utils.h
> @@ -0,0 +1,56 @@

[ ... ]

> +#define HFI_UTIL_MAX_ALLOC   4096
> +#define HFI_PROP_ID(val)    ((val) & 0xfffff)
> +#define HFI_PROP_SZ(val)    ((val) >> 24)
> +#define HFI_VAL_L32(val)    ((val) & 0xffffffff)
> +#define HFI_VAL_H32(val)    ((val) >> 32)

[Severity: Low]
Can HFI_VAL_L32() and HFI_VAL_H32() be dropped in favor of lower_32_bits()
and upper_32_bits() from include/linux/wordpart.h?

Neither macro is used in the series (later DCP files already use
lower_32_bits() and upper_32_bits()), and shifting directly by 32 in
HFI_VAL_H32() is undefined behavior on 32-bit operands.

[1] https://lore.kernel.org/r/55uzx3sa4jor5p7i5erhyuangyfvc3ssp5rgelagk4ysp=
ly2ip@3x46t7swwj56

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D4
