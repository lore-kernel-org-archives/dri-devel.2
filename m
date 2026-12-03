Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7F9606A330
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Yhpcr0XJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 089A210E07F;
	Thu,  3 Dec 2026 15:24:46 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id A511B10E07F
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 15:24:40 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 14650497
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 07:24:37 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id
 A1AA43F7D8
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 07:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1796311479; bh=ur9ztxi0AbPBSclMo8AQUXiym4ObBrmPZRB9aSZStbk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=Yhpcr0XJ4SqNXWpKou9Hixz9JtNRsnhaIcPV0Z97HEColiwyDiTBTWjTTjUOHYW1T
 325AsNEJHk0UGjxMhHlLui+YYnJZZ+4cE0tZrO6xbT8fY/kyWmuRs54334gcaPK669
 y377BxRY8QefmdlEI0z33qAs4z9RCzVRXsn9ELEY=
Date: Thu, 3 Dec 2026 15:24:38 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Karunika Choo <karunika.choo@arm.com>
Cc: dri-devel@lists.freedesktop.org, nd@arm.com,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/9] drm/panthor: Add initial Mali v15 support
Message-ID: <axGJtkVXnUJ8MXhp@e142607>
References: <20261124161952.1053586-1-karunika.choo@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124161952.1053586-1-karunika.choo@arm.com>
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 04:19:38PM +0000, Karunika Choo wrote:
> This series extracts the initial hardware support from the previously
> posted Mali v15 virtualization series. The remaining virtualization
> support will follow separately.
> 
> v5:
> - Collect R-bs from Boris.
> - Removed unused DT properties.
> - Link to v4: https://lore.kernel.org/all/20261119154604.2519184-1-karunika.choo@arm.com/

Pushed to drm-misc-next.

Best regards,
Liviu


> v4:
> - Collect R-bs from Liviu and Boris
> - Squashed 64-bit GPU_ID decoding [PATCH v3 05/10] into v15 enablement
>   [PATCH v3 09/10].
> - Defined devfreq_disabled flag panthor_soc_data to disable devfreq
>   if it is set.
> - Link to v3: https://lore.kernel.org/all/20261118175332.519657-1-karunika.choo@arm.com/
> v3:
> - Split out the initial Mali v15 support into a standalone series,
>   leaving virtualization and arbitration support for a follow-up.
> - Rebased on drm-misc-next (fb191ef626555)
> - Drop the $nodename constraint from the AM GPU binding.
> - Require the arm,zena-css-mali integration compatible followed by
>   the arm,mali-gen5-am fallback.
> - Update the binding example to use the new compatible, three-cell
>   interrupt specifiers, and a single GPU clock.
> - Omit drm-maxfreq-panthor from fdinfo when the maximum frequency
>   is unknown, as on AM systems without an OPP table.
> - Fix the missing blank line after declarations in GPU_ID decoding.
> - Link to v2: https://lore.kernel.org/all/20261110153907.3241978-1-karunika.choo@arm.com/
> 
> Kind regards,
> Karunika
> 
> Karunika Choo (9):
>   drm/panthor: Ignore -EOPNOTSUPP for shader-present nvmem lookup
>   drm/panthor: Rename neural accelerator feature macro to NX
>   drm/panthor: Move register access helpers out of panthor_device.h
>   drm/panthor: Parse and store GPU_ID fields
>   drm/panthor: Move register base offsets to the HW description
>   drm/panthor: Derive MMU AS register addresses from base and stride
>   drm/panthor: Skip devfreq when explicitly disabled
>   dt-bindings: gpu: mali-gen5-am: Add Mali 5th-Gen AM schema
>   drm/panthor: Add Mali v15 hardware support
> 
>  .../bindings/gpu/arm,mali-gen5-am.yaml        |  63 ++++++
>  MAINTAINERS                                   |   1 +
>  drivers/gpu/drm/panthor/panthor_devfreq.c     |   9 +-
>  drivers/gpu/drm/panthor/panthor_device.h      | 105 +++------
>  drivers/gpu/drm/panthor/panthor_device_io.h   |  84 ++++++++
>  drivers/gpu/drm/panthor/panthor_drv.c         |  14 +-
>  drivers/gpu/drm/panthor/panthor_fw.c          |   7 +-
>  drivers/gpu/drm/panthor/panthor_fw_regs.h     |   2 -
>  drivers/gpu/drm/panthor/panthor_gpu.c         |   9 +-
>  .../drm/panthor/panthor_gpu_discover_regs.h   |  42 ++++
>  drivers/gpu/drm/panthor/panthor_gpu_regs.h    |   4 +-
>  drivers/gpu/drm/panthor/panthor_heap.c        |   3 +-
>  drivers/gpu/drm/panthor/panthor_hw.c          | 202 ++++++++++++++++--
>  drivers/gpu/drm/panthor/panthor_hw.h          |  61 +++++-
>  drivers/gpu/drm/panthor/panthor_mmu.c         |  47 ++--
>  drivers/gpu/drm/panthor/panthor_mmu_regs.h    |  23 +-
>  drivers/gpu/drm/panthor/panthor_pwr.c         |   2 +-
>  drivers/gpu/drm/panthor/panthor_pwr_regs.h    |   2 -
>  include/uapi/drm/panthor_drm.h                |  23 +-
>  19 files changed, 554 insertions(+), 149 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am.yaml
>  create mode 100644 drivers/gpu/drm/panthor/panthor_device_io.h
>  create mode 100644 drivers/gpu/drm/panthor/panthor_gpu_discover_regs.h
> 
> --
> 2.43.0
> 

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
