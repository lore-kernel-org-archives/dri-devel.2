Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F552606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUNeFomx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEAAD10FC4E;
	Tue,  8 Dec 2026 15:44:36 +0000 (UTC)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA86910E9BD
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:10:42 +0000 (UTC)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so24070175ad.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 21:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796706642; x=1797311442; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9vipCrf2cmKY1ve6oW0H7p+zazsHh3C8R5JcObEKSgo=;
 b=gUNeFomxZOAsNnQclcrNBl8h3ancZ/8/G8NSEo6CvGGJLZkmNRboWYHWiTnNix5+tI
 rp2pLOiS2hv/RnIa2mrWJknqfFa5yJvAc6zYuXPYxIevjmV8A5erYUK4WoPLPUX9yGC4
 59ztvbbPf0mPbHYfVRzcw4V/INoSPkthqFg/7zQzNPQk5yL7iovLdqjYFurqNWCpy3CW
 XIS/RA6xnOP8UxRIRrbv2BgNIbTYFaZWfVbD/TxsH0AE9ZYw7pPJ0NCtmnrs4qhcdBvU
 Hn6tT81VFz750dEvOMNL1DPKxn4WbGWcVrN6R8p4fIs4I8VFMx9QH2UwvD8DMnvKCfki
 f7oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796706642; x=1797311442;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9vipCrf2cmKY1ve6oW0H7p+zazsHh3C8R5JcObEKSgo=;
 b=qz4tNk29WjPg4wRo6jWVeeA5ILTxhA78Wp9enPQrZnFwtwIUESYA62X/4zkhFPulzO
 OfVBW2IMx6HcX3EYvIJvwHr5ftWM8okjKI0oXM6EOHacA0yRvoVhYcQOtHFnnza0YEgL
 oQFl1BDd5BRaYZ7McdZNpdIstN4JcGd5BWAKWwKdpAEqEWwBaC/wkD2gsT9CYwDt5Oea
 DJvjM9HHJ13BGg8U5UDmhHN6ilIoVunBxi64fqPWhXnGAn37FfZnj+GZO8LvMCZIp1CJ
 PLxrIp//y6FAugq8yqw3GoRgmQktF3/PSrxeVfYBta8BvtPSTqQGYJlA7upE8JCFqg0X
 TLaw==
X-Forwarded-Encrypted: i=1;
 AL+hErFZWdAtd14QnhW+J1B+QUBEys0utJ18qg0aGHqE0iZ/fFqqypDSTKElQqcA1khftLC+LBlBl+zyo5E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEWvO2aj2FiMT4QGSg7bfox2XXtAtIhZF1PT/XkrAeNTeAP2VfW
 itHcill8T5CsMg8BTdeB28o8oRjp1IxuS0L5qrYxtLaiQQnk5AbM95Y=
X-Gm-Gg: AZFdTZeR9MN4z0XXkeZt6iZK0pfArsW/yUG0cEl+DxVQ5nnXCG5WoEvk/uEk6acbM40
 Fxr7OpiUpRKDWyAiV125ygHmCtK5N+TyODPnHNYN7nFrW/C9uG/1MhDjNO7oukaOT2j3AteXYzd
 x/6fsyXJFaiG18rAqMGXly54Cxl9l1TNZqXNXq63Ii3uCmQCfHqunlutYMSAOt8M9kmiosa7jqm
 EVitPrgr55sSQvDUzstlO2bfWSdYJATraXUpHxpuALkVesnFyaig5qxFybizmGZ9eiqo4CS7joe
 kyr/NBfKMTMJRhNqx2x0g0ELfeYieKusNf6piGWt+w44ABnJ0HqiU+qq14JhJXLEtiqi2CYwfxy
 cjLmMn4E/716/eJlf6TxJGJXRa5tUVTa7tOuwscNDvBgKSrvbDRlg0rllG6qrmTGFGAdimuv0rI
 +Uj3L4X6SkU9JJaRA3zfuBtWUomjp9htOzUICOT6ysvLFs3pOUBrd+yfLcWG80tVzsrFEhMfQjK
 p3BUYUrWjaQ26fkm6bc+wfbPOvhDJFBjJO1/dMCj6gwUdPX5luE3IZu6wlDI6DUERUc9dbbBwQH
 IB9itpUzAH5AbKClcIgu/ZiKowMnQILMF+j1JTAKVulFI6n8iuOFRMBNvq/blDhJoX0s
X-Received: by 2002:a17:902:e74d:b0:2f2:93e:717c with SMTP id
 d9443c01a7336-2f2093e7427mr83307005ad.4.1796706642224; 
 Mon, 07 Dec 2026 21:10:42 -0800 (PST)
Received: from localhost.localdomain
 ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e55sm60152075ad.12.2026.12.07.21.10.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 21:10:41 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>,
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 Xuanzhe Yu <xuanzheyu6@gmail.com>, Yige Jiang <yigejiang86@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH 1/2] drm/imagination: Destroy free list FW object on creation
 failure
Date: Tue,  8 Dec 2026 13:10:28 +0800
Message-ID: <20261208051029.17964-2-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208051029.17964-1-yigejiang86@gmail.com>
References: <20261208051029.17964-1-yigejiang86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pvr_free_list_create() creates the firmware free list structure with
free_list_create_fw_structure() and then grows the free list to its
initial size. If pvr_free_list_grow() fails, the error path requests a
firmware cleanup of the structure and frees the free list, but never
destroys the FW object.

The FW object, its backing GEM object and its FW heap allocation are
leaked. The object also stays on the device's list of FW objects with
init_priv pointing to the freed free list: pvr_fw_hard_reset() later
passes that pointer to free_list_fw_init(), which reads the freed
structure and takes its mutex, and pvr_fw_fini() warns that the list is
not empty.

pvr_free_list_grow() fails for some arguments that the earlier checks
accept, not only under memory pressure. For instance, an
initial_num_pages of 0 passes free_list_create_kernel_structure() when
grow_num_pages is non-zero, and pvr_gem_object_create() then fails with
-EINVAL.

Call free_list_destroy_fw_structure() on that path, as
pvr_free_list_release() does. This is the free list counterpart of
commit 804817b9b4fb ("drm/imagination: Destroy the common FW object when
HWRT data setup fails").

This was found by an LLM-assisted static analysis tool under
development. It was not reproduced, as no PowerVR hardware was
available; the change was only compile-tested.

Fixes: 6eedddab733b ("drm/imagination: Implement free list and HWRT create and destroy ioctls")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_free_list.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/drm/imagination/pvr_free_list.c
index faf5e586d8dc..76c1ad72545f 100644
--- a/drivers/gpu/drm/imagination/pvr_free_list.c
+++ b/drivers/gpu/drm/imagination/pvr_free_list.c
@@ -453,6 +453,7 @@ err_fw_struct_cleanup:
 	WARN_ON(pvr_fw_structure_cleanup(free_list->pvr_dev,
 					 ROGUE_FWIF_CLEANUP_FREELIST,
 					 free_list->fw_obj, 0));
+	free_list_destroy_fw_structure(free_list);
 
 err_free_fw_id:
 	xa_erase(&free_list->pvr_dev->free_list_ids, free_list->fw_id);
-- 
2.50.1 (Apple Git-155)

