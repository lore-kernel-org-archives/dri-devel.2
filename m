Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E9A606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ex+T6VIr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B80BD10EAB0;
	Sat,  2 Jan 2027 10:48:16 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 838B810E05C
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 10:33:22 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f7a6713434so14264785ad.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 02:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798713202; x=1799318002; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NVDnV0XlQttUjsFByzwIFZsSCdmOqxe4B1bcKaUgEgo=;
 b=Ex+T6VIryDBvDK7ZX5hGIwrElUFRvYAK8hrc5d5vH2/O3oCK4bSwdYJmlVOyxD6YIg
 khv3nCcgEJBpRdJ1giHp7r5olP8/K0dJIythFWIlaSjHsAHGRHyLw7q3vAjGLHAFGiz2
 i+OLY5zPk8pTKfGC4jyTWeE7t7UYrAzXwvzBUbXUSpPt6kajk1B3SAT5RpvgWeJFVyhT
 I78b1xGBRgs/xux+YK2YoaygDP+B2AjZhdRWm4rrbeBfQaKVBa13e0EM9Z6efKV9M11h
 IUKgzgEnLByI3weg5sU1paXjTyqcRpsgksE5Hh6uv7oOXpyG45aAIszwI9F6xshMZEOC
 ocpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798713202; x=1799318002;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NVDnV0XlQttUjsFByzwIFZsSCdmOqxe4B1bcKaUgEgo=;
 b=RHkWzT0ZJleMNJhk5L/nuNVMVL3Jvatd/NWIblby9hql/bvi4Mjq+UmuArK0DUelQx
 4pKpOvQghkGcawMY0D55DMoIwMi+Z0hYqY2EwG6+Q+q12OfI78rcytuJA2Scr7kQzpTF
 ALmgpNwtZxYe5mD4GgFHA4AFMVSDz6vNmq8hdutHKOfLEZDewrUXaXGloGyp2jN8EkE8
 d0gXfttVybkSsWiISQLR+lBLWddJMeRVldzCXE32tzaSzPX9SPg2xfi6C1dFFl2r7dLo
 gEU1KnXivnr9bM8GdYn/rEidd0w/zJulj6zEtVCR+xvENcowVzI3hwnezPsZaZdvIEsM
 qt4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHfG45+NKA2gvZGN9SJ2OxxEFouz2sNIqNj/1Cd4tRESj7wTf5ftRrrfunvtu8530SD16raS/GGmWs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHIyi/kRLk7SuzxA9VfiD7CLe+kk228Si3PQtXq+Gj3FnIWdkUf
 Hfeuju+zAHCVEVQL9mQ99TvPfBKwwH3QuRk0uq5c+O5G58ZJQ7Oq+FWu
X-Gm-Gg: AZFdTZdvQ3U/tDewKOUVurCWorbYVRT8FkU/jgSfyp/lblfnx68YI9zoxs4d7HH5Vt2
 w4hOrhlM5hEUjUXLQOfA0091ChZ4mGc2w5YvcPDgSPVww4jLqB+TjJzOKHUPjmy49gpCjNS/g++
 9DyTZWEgKbpToELBGnS+xkJT7a8K5g9GXpbz4T8lCiS7Us0dQbxQ2r8PTNPa6JbEzf9AnVMoRSX
 dlXdkNJRrIyiETk6Yg19zjO9vlsqYzp60rl+3pS1P35CKBORmkjhZUWwOMi+Of1rmElIr9AOEx1
 tqLIo5f6697dYxG5dQNtgoKUwAp0O+bsW+ysg/5u0qCzbrvQBlKeZflCvbZiE6I4eNhThpTgy7Y
 LIqHCjIWcOAoSN2QtkTbkXf9Nmdtif4WniWHQ/DClLo3JAnnH2m2LXpyRZc8Oxeu7v7Bwet6VtF
 qZS4BSdABQu7hgAJZ1b/FJXST8MAOYzv7fdYlZOpnZ4Tzj7nbKfkWNrpLHn9IdBwshrHXOqq6lh
 VK+qKCYqi/9Uft2UA98CHNBSg7lCiBLkyffVGl7LhusqcK47AYWJ44kQyPktqV2vgaoP4zGn2pB
 AglEmG+sJ0iRZX8xVCdQQHn9tUmmKH06wTinBARMCOl8vQgn9a0n50wrTuzyQz/FooA/KsHjfin
 5qyzga5YIaWaeKoryhqTr5Q==
X-Received: by 2002:a17:90b:3d92:b0:3bb:9904:9a4c with SMTP id
 98e67ed59e1d1-3bbbbce2405mr34808644a91.6.1798713201952; 
 Thu, 31 Dec 2026 02:33:21 -0800 (PST)
Received: from [192.168.29.105] ([49.43.117.78])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6df083f4sm32452500a91.0.2026.12.31.02.33.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 02:33:21 -0800 (PST)
Message-ID: <3174a507-14de-4c29-88c1-13c6f04919c2@gmail.com>
Date: Thu, 31 Dec 2026 16:03:15 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Subject: Re: [PATCH] drm/xe/pagefault: Wake a worker which is asleep for a new
 page fault
To: Matthew Brost <matthew.brost@intel.com>
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maciej Patelczyk <maciej.patelczyk@intel.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, matthew.auld@intel.com
References: <20261223-pagefault-wake-v1-1-c4412fc147e5@gmail.com>
 <ayzA/y6orgYB7DRS@gsse-cloud1.jf.intel.com>
Content-Language: en-US
In-Reply-To: <ayzA/y6orgYB7DRS@gsse-cloud1.jf.intel.com>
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

On Wed, Dec 23, 2026 at 10:51:43PM -0800, Matthew Brost wrote:
> I don't think you need pf_work->awake though...

Right, that's simpler. I dropped it in v2 and kept current_pf_work.

I kept the wakeup in xe_pagefault_queue_pop() though. Requeuing
faults doesn't wake another worker, so one worker can end up
servicing all of them.

With 8 workers and 16 faults, that took 323 ms without the wakeup
and 62 ms with it. That's on UML with a 20 ms sleep per fault.


Rahul
