Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F1D606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 02:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JTu8sOim
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AC2310E367;
	Sat, 19 Dec 2026 02:48:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5CA510E011;
 Sat, 19 Dec 2026 02:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797648488; x=1829184488;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=rgT0JgI+dE0XdZJkrmsjyZY2XvWxXsZTqXXh3qxPD1Q=;
 b=JTu8sOimYKCE97Fu08ueIl09Olb1yFhm1V5dzFMFw8X600t/B/4QXwT+
 bpdv4OwwDo5tWuhR30Ctxztf8BBdtaadFi4NdcAbyzgqUHR7EH/jvCViq
 vUTE4h9JLkO0Q9VoxIVQdqvEW3VZUfkmQLmDp8Rix2zBqq1t2/2gDt1z3
 1E4zL4UnxwaWHwwk5lpxah+nTECZoFpHfeEvOEw6rBL3PeMlYOFwwaPN7
 lDbkPbnL6AkIwSSFFmS9S1xyrRNT9OdQma8xNs2hbwq7CwCZyi7DQy2dP
 /bMjTyumq50BEM5xndhnZkwPFl2ovxUORtPKofbGBB0dKym3VcxFrVTAl A==;
X-CSE-ConnectionGUID: Tqu+GBBxQomOiiYNEPj7ww==
X-CSE-MsgGUID: 0zeJ3eeCTcKNmQp6APAhfw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6737617"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6737617"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 18:48:06 -0800
X-CSE-ConnectionGUID: +Mi6D1GiTmSzmtFOFvr82Q==
X-CSE-MsgGUID: jYD+2mLPQh2tbkwxVn0AYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="20147591"
Received: from black.igk.intel.com ([10.91.253.5])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 18:48:04 -0800
Date: Sat, 19 Dec 2026 03:48:01 +0100
From: Raag Jadav <raag.jadav@intel.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Ramesh Babu B <ramesh.babu.b@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 anshuman.gupta@intel.com, badal.nilawar@intel.com, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] drm/xe/i2c: Prevent IRQ race and UAF during
 xe_i2c_remove()
Message-ID: <ayXwYV_FBxtsUVMl@black.igk.intel.com>
References: <20261217144218.428160-1-heikki.krogerus@linux.intel.com>
 <20261217144218.428160-3-heikki.krogerus@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217144218.428160-3-heikki.krogerus@linux.intel.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:42:18PM +0100, Heikki Krogerus wrote:
> xe_i2c_remove() runs from devres while the xe interrupt handler is
> still installed, but nothing waits for a handler that is already
> running:
> 
> - xe_i2c_irq_handler() reads xe->i2c twice, once in
>   xe_i2c_irq_present() and once for xe_i2c_handle_smbus_alert(). If
>   xe_i2c_remove() clears xe->i2c in between, the handler dereferences
>   NULL.
> - A handler that is still running can queue i2c->amc->work after
>   xe_amc_exit() has freed i2c->amc, or touch struct xe_i2c after
>   devres has freed it.

This looks can be fixed using disable_work_sync()? xe_i2c_irq_reset()
already guarantees that the IRQ will not fire while xe_amc_exit() does
the cleanup.

> Fix this by having the handler read xe->i2c only once, and by having
> xe_i2c_remove() first disable the I2C interrupt (with a posting read),
> then clear xe->i2c, and then wait for running handlers with
> xe_irq_synchronize_irq() before tearing down the AMC. The wait is
> skipped when the I2C interrupt was never enabled, for example in boot
> survivability mode, where xe_irq_install() is never called.
> 
> Because xe->i2c is now cleared before xe_amc_exit() removes the AMC
> alert sysfs file, make amc_alert_reason_show() handle a NULL xe->i2c.
> device_remove_file() waits for running readers, so struct xe_i2c and
> i2c->amc stay valid for a reader that saw a non-NULL xe->i2c.

You can simply protect amc_alert_reason_show() with drm_dev_enter/exit(),
this'll make sure the reader is reading from a valid device.

Raag
