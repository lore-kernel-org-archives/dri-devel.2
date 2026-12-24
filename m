Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7AF606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADG3mm5E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDD9710F28B;
	Thu, 24 Dec 2026 06:09:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92B9410F060
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:09:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9ABEC60F2F;
 Thu, 24 Dec 2026 06:09:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96581F000DB;
 Thu, 24 Dec 2026 06:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798092563;
 bh=ubVRnJeaiPLSScBP6LE4dZ9uzmoxFDU0gefZRYeNyzM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ADG3mm5Ekm/XdF40LxRBYQS06dP1Zf/xmWK5uk0zH3dBZBx+tBxuW3cvV8BdCOYBy
 Lm910I1YEM8wvZ+dDNxtJsSZDY9Up8TDVAJJqyl378TLq/x3nTMO9pOHpXdgoy4L6T
 xXD7CPWYUyrNeCzdVB9kOnf1f/V08CVwfEt+r43SrN6UPE2PO/Pd6ZocbRa9CCv2h2
 q5IdrJ88f+0fy92nRRfKwyUxYtrzqpMdiIHaYYeXjrrL0PXXGhcBmAHGweZN9I4tNG
 0++UlTPhSR04G7sQVS4JUi7p+mmNnxnApBrn/wmYT6ACdCx68euztQzE2xehJ+fPBE
 +Ei1NfYZ5ANmg==
Message-ID: <sashiko-outbox-286913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/25] virtio: Add vendor-specific device ID
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:09:22 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] virtio: unallocated VIRTIO_ID_VENDOR (52) exposed in UAPI
  before TC approval
- [Medium] virtio: shared VIRTIO_ID_VENDOR breaks virtio_bus matching
  and probe fallback
--

commit 3ec90c828f0efba6767524ddffc66ca80f916bab
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

virtio: Add vendor-specific device ID

This commit defines VIRTIO_ID_VENDOR as device ID 52 in the VirtIO UAPI
header for generic vendor-specific VirtIO devices.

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
> =20
>  /*
>   * Virtio Transitional IDs

[Severity: Medium]
Should VIRTIO_ID_VENDOR be exposed in include/uapi/linux/virtio_ids.h before
the OASIS VirtIO TC formally allocates device ID 52?

Device ID 52 maps directly to fixed identifiers across transports, including
PCI device ID 0x1074 in vp_modern_probe() and Device Tree compatible string
virtio,device34.

If the TC assigns 52 to another device or picks a different value, UAPI, DT
bindings, and firmware will permanently collide because exported UAPI macros
cannot be changed without breaking userspace ABI.

[Severity: Medium]
Can multiple drivers from the same vendor safely share VIRTIO_ID_VENDOR and
distinguish functions via platform or DT description?

virtio_dev_match() matches only on (id.device, id.vendor) and ignores
of_match_table, so any driver sharing { VIRTIO_ID_VENDOR, vendor } enters
virtio_dev_probe().  Before drv->probe() runs, virtio_dev_probe() sets
VIRTIO_CONFIG_S_DRIVER, calls finalize_features(), and latches FEATURES_OK.

When a mismatched driver returns -ENODEV, virtio_dev_probe() sets
VIRTIO_CONFIG_S_FAILED without resetting the device.  Because
virtio_reset_device() only runs once in register_virtio_device(), the next
matching driver probes a device left in FAILED state with wrong features.

virtio_uevent() also collides on MODALIAS=3Dvirtio:d%08Xv%08X, and
virtio_device_of_init() and virtio-device.yaml only allow virtio,device34
with no vendor or function discriminator.  Supporting shared vendor devices
needs bus-level sub-identification before virtio_dev_probe() mutates status.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D1
