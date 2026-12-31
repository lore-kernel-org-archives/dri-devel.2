Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D5F606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h17mAHrs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B55310EB47;
	Sat,  2 Jan 2027 10:50:56 +0000 (UTC)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B65D510E13E
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:23:04 +0000 (UTC)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f7a6713434so14256765ad.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798712584; x=1799317384; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XLn1jTkz1NWFf+RZ3U3Ztp184g4QiwD4pszcAxk+KP8=;
 b=h17mAHrs+3+YoThqZTHN4fsDzmEZ2tUrN1LdfLa8kx07xaR4YYJCWXlSs8HiKdJMdz
 nX/cNKwrNhQ8xk8W6n8Md4nWgyusBj2RL8IswzFm2TeU1jlPCGLb3ej1XYnAQ42BU7kA
 vcpF89rcOcWz5tAnRu0xDHMiFcLGaRbAR53PSL9ZF9x41eS1roopktV0O3bq2ZT9Z7H9
 YXCEir6wHICt87QpMZRUs+/kaJgFu38jEomdshQHlPb9kvB8J1/fwsxQAa2tNRNsLA3W
 3NybO4h/GdOf+jkgPvPcegmsMCb2qEbtNMgBobqLU6nqHN53eHOoLkMo9nWCG08CHxBX
 BqEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798712584; x=1799317384;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XLn1jTkz1NWFf+RZ3U3Ztp184g4QiwD4pszcAxk+KP8=;
 b=MRmnOAHSRCFzC8r+wyF3MJypuZCdyC8apRzLGhQIitN/IyC6XOvthfAFHmzgJov4xq
 nqyx+pA0369XHhXCAZHTZloGc+SAjXTGacoscjZr99sQF79PmRwFizZ7LaDa0lclBNOS
 AGbpfvGxo4pNQ2bWWIO2YK7/7LgQLzRNGN+EBqxQW1KHDNsEdSifSd65xLpniNtg5NDU
 JKnISBoAwf9+zqUxm4QxCyC/xeQ8sUCW54NBtXALLvi8WcJTg0BqL/dpgDblX38whSq/
 BbOVxBXTW9B9tHYRNz016ZFs2+nmUH7DESL8MComTibpJ9CF5dfsEEpxTOj6D5ZglhMM
 XhHA==
X-Forwarded-Encrypted: i=1;
 AL+hErFc4K5k2OW0Ng/FOApQ0i3grkc2BKZGjSa2Yv3h5zMUHA5Pju/wzBZgh1bYJuf7+bMJKA5+0B1StYw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGZhviFGqTLomaN0vCZuo40Oa9psPrIPJf9mDrEDlvApSNA5k/5
 3XcDWRXqjJXG4nvF1aILv6Cg8gTUopCe2hWAWDsq/5q0gmN5SPCVcXP8
X-Gm-Gg: AZFdTZfLgHZtpkLun+basX/qM5pnxhVTrOaCdUQGAfCDeN6OczeyhIqjPply4/I1IbK
 wppi0kNhfo/GlMFhdptC8H68DjDLvYtlc6rJS0s/btHEVWzGgehxonCU867VoZq5glUpwzczCh/
 EgsdDyuI0mDwXg9iMMP1S8mXYNnzi3XwXL6TkyMTTvALY3wFNWNQBL/TPyATbZrpG0cf+6z3l3h
 jYL0/RFEDAKAUuG1+CwJa5t7dtmM83Cm5V1GVeNEQxKbutOQ7qqpsXDGZT9grh60MusZ7fZbI3E
 Btt7PDu2aiWTDkZzOIhcHQK7ddRSy1nkggu2RWOqaIzkE60ifdYiFAaXqdrFCDHRiBBRnmPVd6S
 I5ZD2MOfBwqYj58DYo4sfkzCO1ZX2wPjn1WbetxLeOr2UP1QxObbwI52Pgg+W4bo5HQ4iZyO/bY
 /Nv7ScqtmRcGFJ6CzPtJUHP5lV2lpNpMl3CuQROxAYnWfn74GOXvO5pvjzJLpik6BHIZ1SinFa6
 pZ8fuBkJp1QdBSCm1k/DybIF1Jwj0MI34QQoGAPYI+0L70euGRO2sfYXvKpADzopGEMEJ44y7WB
 fh+P+TnJgL0QmUYI+VYq3shdk2LhkI4uJRtSJXG/9RsW0LKqYWHMM86dANIFEiKJwDlqSkO4sWl
 ne90CctkVLSJrBL1uiw+K/WvAEgjW/MFK2yDAcArj8ko=
X-Received: by 2002:a17:903:3d10:b0:2f0:7707:227c with SMTP id
 d9443c01a7336-2f772325c31mr413948065ad.4.1798712584190; 
 Thu, 31 Dec 2026 02:23:04 -0800 (PST)
Received: from [192.168.29.105] ([49.43.117.78])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7b814c1e4sm144499355ad.65.2026.12.31.02.23.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 02:23:03 -0800 (PST)
Message-ID: <b5511139-63d6-4740-afe2-c6927fc5960f@gmail.com>
Date: Thu, 31 Dec 2026 15:52:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Subject: Re: [PATCH] drm/xe/userptr: Wait for the deferred TLB invalidation
 before unmapping
To: Matthew Brost <matthew.brost@intel.com>
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261223-userptr-tlb-wait-v1-1-57cd101144d6@gmail.com>
 <azLBVLRrt9vsInEe@gsse-cloud1.jf.intel.com>
Content-Language: en-US
In-Reply-To: <azLBVLRrt9vsInEe@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 12:06:44PM -0800, Matthew Brost wrote:
> I think 'err = xe_vm_invalidate_vma(vma);' is actually dead code, right?
>
> e.g., We could write this like:
>
> xe_assert(xe, userptr->tlb_inval_submitted);
> xe_tlb_inval_batch_wait(&userptr->inval_batch);

We still need it when pass1 defers on an unsignaled fence.

In that case pass1 sets finish_inuse but doesn't zap the PTEs or
submit a TLB invalidation. xe_vma_userptr_invalidate_finish() then
calls xe_vma_userptr_do_inval() with is_deferred set, so the proposed
assert would fire.

In v2 I wait for the batch if tlb_inval_submitted is set and call
xe_vm_invalidate_vma() otherwise.

Rahul
