Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB62606A683
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PosUJaO9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 217AE10EBC8;
	Sat,  2 Jan 2027 10:51:31 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63B4310E162
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 05:43:04 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f7a6713434so15342725ad.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 21:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798782184; x=1799386984; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:subject:references:cc:to:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zwOvLP0Q3/z8/QYBZhBndPxwLWYg302Va0aRMFK85wQ=;
 b=PosUJaO9c7nex7LESWmilcFvgaZQgByjVkV7ShKJj1mBZ/5O+jDlXyUjgZHzRws/+T
 KV7LY/RUSun38sp7PZCMKtDyN3+SyqOUIcl/tWjkgc1laqp1YXDOBG6zvOT9qRSO/OfW
 XkRFlpFF8EKlgnpOR8kc/v4ilTc6/9dq1tYcb6ezUhaUu18L/4hpLDHa3iYN5C3U+c6K
 hOpar5yuq5ht1pXUU/AFBAz5jqPt+cT3rZxLyEiqoG6O+Ol5sjN587XJXmkb6v3zQ0Di
 jSZPZUOSuBz0rJN94x4Xjkj1iKQ/hM2PozOAp1iWtvi3kO5Reis7SdXdkBMC88W2gbgw
 u7/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798782184; x=1799386984;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:subject:references:cc:to:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zwOvLP0Q3/z8/QYBZhBndPxwLWYg302Va0aRMFK85wQ=;
 b=QInSsmdHfBNlTIUuXPYBL0PRf3bzB+uK+kogw2NI/g9oqxVZDIyxWpT/VBayC/djtL
 lyNPgB36sqmU2xavlhSXa0Mx7SQnofzlhVQlz/qFEaPFIqHgJahXMewDWVB/ThnPxmRX
 vua+4DCHBvzPEl5uS6SM27vionUSLjnq8fIFD2hdLMBZ8Xks8j85HrZe+Y4VHwmP+Bct
 idYHkhKAtg2TSs/t9feM7z8+4d3RTr5tuYnMpEOR0kwbOr+zkHq6L2HwahKgznoXPnmq
 EI/vAy8KVew3Wadfq8ynDZEAqA687YPKD+AbyybTdHfybp36zP+TC678DDshDKa1x3Lv
 F1Tg==
X-Forwarded-Encrypted: i=1;
 AL+hErE/d4LAiVGhP0ZXGaCc2NwcQTxeuO36Wx7LQieH74nDAqLjmxhbBGzF9BxzTxqauya68yTTCbx/dsI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEjoQ/RFevcSMj8UJ5BBDfbvvUMKhRZAudCHExBhOp5g92Gwm14
 PuCohdgPOfEs4KUi7oiuBY2e2CHRrXYZ0TR/WUO/RNGpRS6RjKxCwQMF
X-Gm-Gg: AZFdTZduYROFU7lgqm3ZIBbJfETAP4O1Nii/od95i2EB4Rt5urVinOLXj9e1Bsws/fO
 S48hf+DpJNASN/nnUnNK6JhTkCsdxQuesOKtBjOCkoOKYw3Bab4Lyx59JJiPeLWu1ucr4x5IviQ
 RxOc5RN/uh5WDg+GJLXTFfxRnD5SFq++TveHeK/I9m5lNhyX7JMuPnT0yu3s7D+d9Gizc8+yifQ
 HQOwbKrzFCIxjeF9IdPVck9Fkw7/ZXhAMOj+3ylN4du7GDQMxVUg+5rHeDKfjQm5Ep9Fk9EWqnW
 DdTUlJ10zKCEX9J5HtCAzVf0dSx6JqN9yjpdHskXOA9tG/43drfYzpPH1MTlAkrG3N6a2m4jM3Q
 5TedQf3nb1Yz8MNrtmmXto66CDtD3N1pr4miaTQf0NGdicQ8CA8hur3OMifkz46lYmDeU3WrTRM
 C44I4xfbmKcR2dD5Y+Vj0OfPH325K6yPWm8bwsIiZxz1Z2oKiCZ0rjxilONK2sRvb9JO1SIwIIJ
 aRLVVmCISmedfjrFp30XPuYWDS7cZr2TTL8g90vC3Fm/2HO5Ogq+AWsea3nJKnqjGFXQ7sjywHN
 o5NJYxsAsMoVFq0caU2BXxsTy2gHk619m1Vq4oid2dAQpwjpjiKp4QaIrJ9d99ycgbVIU3maMxy
 Sd9oSq/PEK8IoChBV/gWm7A==
X-Received: by 2002:a17:90b:4b89:b0:3b0:9e2c:9b55 with SMTP id
 98e67ed59e1d1-3bbbaf64feamr43218199a91.2.1798782183838; 
 Thu, 31 Dec 2026 21:43:03 -0800 (PST)
Received: from [192.168.29.105] ([49.36.209.215])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce472a28a66sm11493669a12.13.2026.12.31.21.43.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 21:43:03 -0800 (PST)
Message-ID: <b07f5896-cc76-4f68-846b-43c829468d10@gmail.com>
Date: Fri, 1 Jan 2027 11:13:00 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: sashiko-reviews@lists.linux.dev, matthew.brost@intel.com
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <sashiko-outbox-293922@kernel.org>
Subject: Re: [PATCH v2] drm/xe/pagefault: Wake a worker which is asleep for a
 new page fault
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
In-Reply-To: <sashiko-outbox-293922@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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

> Can calling xe_pagefault_wake_worker() from inside a running worker bypass
> flush_workqueue(xe->usm.pagefault_wq) during PCIe FLR preparation?

Yes, but this isn't new. The worker already requeues itself after 20 ms,
and the CT is still enabled here, so new faults can queue work too.

> Does this unconditional xe_pagefault_wake_worker() call cause spurious worker
> wakeups and double-queueing on normal multi-fault bursts?

Yes. The worker then finds the queue empty and returns. Without this
wakeup, requeued faults are serviced one by one: 16 faults of 20 ms take
323 ms instead of 62 ms with 8 workers (on UML).

Rahul
