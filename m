Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02A4606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMDwi6E6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F52310E5D6;
	Wed, 30 Dec 2026 06:23:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D41310E5D6
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:23:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6756340F7F;
 Wed, 30 Dec 2026 06:23:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81801F000DA;
 Wed, 30 Dec 2026 06:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798611832;
 bh=PgZ9lZT/7HGtsLwn1cRe7c9JXkz9QDVxXmMZpiMGtcI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IMDwi6E6lJXcs2Zr2vDJ4qw8c3zujrs7QrTuKNoqY/UQ+ERbumwgVibUDPyrV5ESD
 oJWRCzxyDcBjpt6uVFbC0fk5XEKIYSm/AAnNl5cU3gqB2fKfzOkhDvtp0kI0iw02xb
 9MY2kYe8HkjONtt1AUsGnOYsJI8fIYSgX3QDDy/Dr6RuMX6qARMJp+O0GwUb9TVx6X
 yjhIjXfLYCf5herL7AGX9GZW4GdSylhuwEsuM20VZy+kDmKSKrWiQdc1IpPGW++AzE
 cdSCH9bhFKK5MkBDB1SsJXcaQgogr1+C5tMoXVCy1A/eaIugicwBlg1IGeqhaN71Bp
 6fTI8Y2wYMZvA==
Message-ID: <sashiko-outbox-292342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/25] virtio: Add vendor-specific device ID
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-1-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:23:51 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] virtio: unallocated VIRTIO_ID_VENDOR (52) exposed in UAPI
  before TC approval
- [Medium] virtio: shared VIRTIO_ID_VENDOR breaks virtio_bus matching
  and probe fallback
--

commit 4841b730c08c9c47f968e1a15f516b37348ea7ff
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

virtio: Add vendor-specific device ID

This commit defines VIRTIO_ID_VENDOR as device ID 52 in the VirtIO UAPI
header so vendor-specific VirtIO functions can share a single device ID.

> diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_=
ids.h
> index f9056af0c6223..9a8b6a6a03a48 100644
> --- a/include/uapi/linux/virtio_ids.h
> +++ b/include/uapi/linux/virtio_ids.h
> @@ -70,6 +70,7 @@
>  #define VIRTIO_ID_GPIO			41 /* virtio gpio */
>  #define VIRTIO_ID_SPI			45 /* virtio spi */
>  #define VIRTIO_ID_MEDIA			48 /* virtio media */
> +#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */

[Severity: Medium]
As reported by Michael S. Tsirkin on v4 [1], can VIRTIO_ID_VENDOR (52) be
exposed in UAPI before formal OASIS VirtIO TC allocation?

Once exported in include/uapi/linux/virtio_ids.h, device ID 52 becomes
permanent ABI and maps directly to fixed transport IDs such as PCI device ID
0x1074 in vp_modern_probe().  Merging it before TC allocation risks a
permanent ABI and protocol collision if ID 52 is assigned elsewhere.

[Severity: Medium]
Does sharing VIRTIO_ID_VENDOR across multiple functions of the same vendor
break virtio_bus driver matching and probe fallback?

virtio_dev_match() matches only on (id.device, id.vendor), so when two
drivers claim { VIRTIO_ID_VENDOR, vendor_id }, virtio_dev_probe() runs on
the wrong driver first.  Before drv->probe(), it sets VIRTIO_CONFIG_S_DRIVE=
R,
finalizes that driver's features, and latches VIRTIO_CONFIG_S_FEATURES_OK.

When that driver returns -ENODEV, virtio_dev_probe() sets
VIRTIO_CONFIG_S_FAILED without a reset.  Since __device_attach_driver()
keeps probing and virtio_reset_device() only runs in register_virtio_device=
(),
the next driver probes a FAILED device with the wrong features latched.

virtio_uevent() also emits MODALIAS=3Dvirtio:d%08Xv%08X using only device a=
nd
vendor IDs, colliding across functions of the same vendor.  Likewise,
virtio_device_of_init() and virtio-device.yaml only match virtio,device34
with no vendor or sub-function discriminator.

Supporting multiple functions under VIRTIO_ID_VENDOR requires bus-level
sub-identification, differentiated modaliases, and resetting the device
between failed probe attempts.

[1] https://lore.kernel.org/r/20261224034535-mutt-send-email-mst@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D1
