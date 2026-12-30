Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD67C606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6mIe3gZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BC6110E622;
	Wed, 30 Dec 2026 06:31:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDB3610E274
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:31:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 64B0A61273;
 Wed, 30 Dec 2026 06:31:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983241F000DA;
 Wed, 30 Dec 2026 06:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612262;
 bh=MdfHMcIgsjF5//ZP9LatZN0AjVaPC9ATAZsz5SkdQw0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=f6mIe3gZr2gMtdlroOf9EcCZNlv8cdDyVqmUacOx1Gx0eN4mz8qPx1I82TlJ6ZvPG
 Z57JKYQuUZiWORn0rFwPRv9YBwEC9dpdjqdWGkBB3OOQCPXmecCQvdQ0JEjspRktBh
 ZzYe8CZ3V1KZZhDCf9CrNLY0MX6sOWB72BseKY/8g8NzNtGuxmlfulnHuKWnTepqVC
 S27E28ItDBiNlXFDVxgVO5cAXUS60bWY2Je05SAd9glVHY++I2zpR5Y8Vf3t4bL2xl
 /z7A4nHPZyxuALcn2JtmpThk3N1ltpPjmC5ZsCTDEda3aXXL1UhkEmN5tI/2TlyP/z
 z5lgaTLBEOCyw==
Message-ID: <sashiko-outbox-292356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 04/25] drm/msm/dcp: Add HFI packet helpers
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-4-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-4-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:31:01 +0000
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

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] drm/msm/dcp: Kconfig =3Dy dependencies break allmodconfig and
  modular builds
- [Medium] drm/msm/dcp: display driver remains coupled to VIRTIO_MMIO
  and QCOM_IPCC
- [Low] drm/msm/dcp: Kconfig help text contradicts DT bindings and
  default y
- [Low] drm/msm/dcp: HFI_PACKET_SIZE_MAX 20-bit constant mismatches
  21-bit field
- [Low] drm/msm/dcp: missing 4-byte packet size alignment check in
  hfi_sanitize_cmd_buff()
- [Low] drm/msm/dcp: O(N^2) packet traversal in
  hfi_unpacker_get_packet_info()
- [Low] drm/msm/dcp: duplicated HFI_PACK macro, key decoding, and extern
  C guards
- [Low] drm/msm/dcp: missing little-endian types and conversions in HFI
  helpers
- [Low] drm/msm/dcp: unreachable bounds check in
  hfi_util_kv_parser_get_next()
- [Low] drm/msm/dcp: unused HFI_VAL_L32/H32 macros duplicate wordpart
  helpers
--

commit a859314adda89bdf5cb6854e1a5bf0caff56bf7c
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Add HFI packet helpers

This commit adds the DRM_MSM_DCP Kconfig option and implements the HFI
packet definitions, packer, unpacker, and key/value parsing helpers for
communicating with DCP firmware.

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
As reported by Dmitry Baryshkov on v2 [1], should the DCP display driver
remain coupled to VIRTIO_MMIO and QCOM_IPCC rather than splitting out a
separate DCP + IPCC VirtIO host driver?

Hardcoding the VirtIO-MMIO and IPCC host dependencies into DRM_MSM_DCP
(and wiring dcp_virtio_probe() and dcp_power_get_from_vdev() to expect a
virtio,device34 DT node and a qcom,dcp-power grandparent device in later
patches of this series) prevents the display driver from working over
standalone virtio-mmio or virtio-pci, such as VM passthrough.

[Severity: Medium]
Does pinning VIRTIO_MMIO=3Dy and QCOM_IPCC=3Dy disable DRM_MSM_DCP under
allmodconfig and modular builds?

Both VIRTIO_MMIO and QCOM_IPCC are tristate provider drivers that export
no symbols, so they become =3Dm under make allmodconfig and drop
drivers/gpu/drm/msm/dcp/ from compile coverage.  Depending on the
framework or using the tristate-safe pattern (such as VIRTIO=3Dy ||
(VIRTIO=3Dm && DRM_MSM=3Dm)) would allow modular builds.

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
Does the help text match the DT bindings and the configured default?

The bindings and driver use a direct IPCC mailbox channel and interrupt
rather than SMP2P, and qcom,dcp.yaml requires compatible =3D
"virtio,device34" plus reg-addressed interface@N and dsi@N child nodes
rather than topology-only DPU/bridge nodes without compatible or reg.

In addition, default y contradicts "If unsure, say N." and silently
selects DRM_MSM_KMS, DRM_MIPI_DSI, and DRM_DISPLAY_DSC_HELPER on GPU-only
DRM_MSM configs where VIRTIO_MMIO=3Dy and QCOM_IPCC=3Dy.  The select
DRM_BRIDGE_CONNECTOR is also redundant because DRM_MSM_KMS already
selects it.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_pack_unpack_common.h b/drive=
rs/gpu/drm/msm/dcp/hfi/hfi_pack_unpack_common.h
> new file mode 100644
> index 0000000000000..b767e6ee8e405
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_pack_unpack_common.h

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
Should HFI_PACKET_SIZE_MAX be 0x001fffff to match the 21-bit size field?

struct hfi_packet documents the packet size field as bits [20:0] and
GET_PACKET_SIZE() masks 21 bits, so 0x000fffff causes hfi_create_packet()
to reject valid packet sizes in [0x00100000, 0x001fffff].

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_packer.h b/drivers/gpu/drm/m=
sm/dcp/hfi/hfi_packer.h
> new file mode 100644
> index 0000000000000..460c11c724162
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_packer.h

[ ... ]

> +#ifdef __cplusplus
> +extern "C" {
> +#endif /* __cplusplus */
> +
> +#include <linux/kernel.h>
> +#include <linux/string.h>
> +
> +#include "hfi_pack_unpack_common.h"
> +
> +/* Pack a property ID, version, and size into one key. */
> +#define HFI_PACK_KEY(property_id, version, dsize) \
> +	((property_id) | ((version) << 20) | ((dsize) << 24))
> +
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
Can HFI_PACK() simply delegate to HFI_PACK_VERSION() with version 0
instead of duplicating the macro body?

Property key decoding is also duplicated across HFI_UNPACK_KEY() in
hfi_unpacker.h, HFI_PROP_ID()/HFI_PROP_SZ() in hfi_utils.h, and
open-coded bit masking in hfi_unpacker_get_kv_pairs().  In addition,
hfi_packer.h and hfi_unpacker.h are private kernel headers and do not
need #ifdef __cplusplus / extern "C" guards.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_packet.h b/drivers/gpu/drm/m=
sm/dcp/hfi/hfi_packet.h
> new file mode 100644
> index 0000000000000..80c6b2b64cfd6
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_packet.h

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
> +
> +/* HFI packet: size [20:0], payload type [31:21]. */
> +struct hfi_packet {
> +	u32 payload_info;
> +	u32 cmd;
> +	u32 flags;
> +	u32 id;
> +	u32 packet_id;
> +	u32 reserved[3];
> +};

[Severity: Low]
Should these wire-format structures use __le32/__le16 with little-endian
conversions (or depend on !CPU_BIG_ENDIAN)?

The VirtIO driver negotiates VIRTIO_F_VERSION_1 (little-endian), but
struct hfi_header, struct hfi_packet, and the shared descriptors in
hfi_defs_common.h use host-endian types and hfi_packer.c/hfi_unpacker.c
access them directly without cpu_to_le*()/le*_to_cpu(), which breaks DCP
firmware communication on big-endian kernels.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c b/drivers/gpu/drm=
/msm/dcp/hfi/hfi_unpacker.c
> new file mode 100644
> index 0000000000000..e5b1a1c48b014
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c

[ ... ]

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
Should hfi_sanitize_cmd_buff() reject a packet_size that is not 4-byte
aligned?

struct hfi_packet is not __packed, so an unaligned packet_size from a
malformed multi-packet firmware response misaligns subsequent struct
hfi_packet and payload_ptr pointers, triggering unaligned 32-bit loads
(UBSAN alignment warnings) and defeating the IS_ALIGNED(kv_payload_offset,
sizeof(u32)) checks in hfi_unpacker_get_kv_pairs_count() and
hfi_unpacker_get_kv_pairs().  Symmetrically, hfi_create_packet() does not
verify or pad payload_size to 4-byte alignment.

[ ... ]

> +	hdr =3D cmd_buf_hdl->cmd_buffer;
> +	if (GET_HEADER_SIZE(hdr->cmd_buff_info) > cmd_buf_hdl->size ||
> +	    packet_num > hdr->num_packets || hfi_sanitize_cmd_buff(hdr))
> +		return -EINVAL;
> +
> +	packet =3D hfi_packet_at(hdr, packet_num);

[Severity: Low]
Does calling hfi_sanitize_cmd_buff() and hfi_packet_at() on every
hfi_unpacker_get_packet_info() lookup make multi-packet iteration O(N^2)?

When dcp_hfi_resp_work() loops over all packets in a response buffer,
each call rescans the entire buffer and re-walks from packet 1 instead of
validating once and advancing a cursor linearly.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_utils.c b/drivers/gpu/drm/ms=
m/dcp/hfi/hfi_utils.c
> new file mode 100644
> index 0000000000000..71e720ffe3f0e
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_utils.c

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
Can the second cur_offset > max_index check ever be reached?

The earlier check already guarantees cur_offset + move <=3D max_index
without unsigned overflow, so the second check is dead code.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/hfi/hfi_utils.h b/drivers/gpu/drm/ms=
m/dcp/hfi/hfi_utils.h
> new file mode 100644
> index 0000000000000..61fdc483ad476
> --- /dev/null
> +++ b/drivers/gpu/drm/msm/dcp/hfi/hfi_utils.h

[ ... ]

> +#define HFI_VAL_L32(val)    ((val) & 0xffffffff)
> +#define HFI_VAL_H32(val)    ((val) >> 32)

[Severity: Low]
Can HFI_VAL_L32() and HFI_VAL_H32() be dropped?

They are unused across the series (all DCP callers already use
lower_32_bits() and upper_32_bits() from include/linux/wordpart.h), and a
direct shift by 32 in HFI_VAL_H32() is undefined behavior on 32-bit
operands.

[1] https://lore.kernel.org/r/55uzx3sa4jor5p7i5erhyuangyfvc3ssp5rgelagk4ysp=
ly2ip@3x46t7swwj56

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D4
