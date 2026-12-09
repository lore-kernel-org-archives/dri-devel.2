Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAF4606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=URnVLMd2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 157CF10E649;
	Wed,  9 Dec 2026 21:08:18 +0000 (UTC)
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com
 [209.85.160.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E565910EA53
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:08:11 +0000 (UTC)
Received: by mail-oa1-f43.google.com with SMTP id
 586e51a60fabf-4adf4431ca0so369975fac.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 13:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796850491; x=1797455291; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sDkgoxDISV40S0vWuFwNdkbCBHOj19Tvx8BmXNnuKHQ=;
 b=URnVLMd2q4SQ5kzPZMNw7dgPxoAlJvxkcOcCuu2dvE9PHtu+iTe20GE7kbt8QwGvKi
 mbmnaH6yDNhFjCASKBZ/9sPHENZmnujVnswzRg0JPxPtcRguwwqsiUNpkh+t3Naa8QF6
 UubwYJ01ZmrHMAqOr/8JSpTVTQg6D5Eccd2Kqac/VRILafV72lfu3WjGlQolIxLQ3Xma
 TqyPmTVTkECRbzFRLx6jxFg6vOppDQypK0+XV/pw1oqJfjuQx1tgspWhnRf6cbeJup5T
 Hm9ctKpPDdCHGZRjftwn1SlQJ6AqYr4Q3cToddyVtsS/8U+4cU80pM28LlpYgHG8zmgR
 EjFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796850491; x=1797455291;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sDkgoxDISV40S0vWuFwNdkbCBHOj19Tvx8BmXNnuKHQ=;
 b=npgYvXvJNzAgFzD+GEgplLENBj8YtwaeDn7D0zz5OftvHJ2FNoRgJfzixFIAAuTB84
 FtoDmqhE02FTkxsjYh6DtBKRMXFsprvx6H86LUkonmfKmHrI8oAU8B6eYtVSJ8fP7oMn
 l4HUw9KTsmp64ou3v06ZqmSkW7K6Tr0OiVQPK74Ho0vRZ5Vm8/OsqoBylTK2sd28Jxop
 lN4F7chg+5feX6QGoiJiesf/7b2AuuY01htl63xM3SkVRz/SrjsUIUkqDOXDP807nFSD
 PyQOWmC9X9Awfhyjd7z+eBl9G50BgzJ4iACjmoD7dBM8lwocftTDR2iMzAmf8NdMqxdD
 TIIA==
X-Gm-Message-State: AB4q+uHA4z4RU5g9/ckXS7Lqjd70mLy4egCAnbQzxwYjkpFiGdMbkpZy
 EnP5Zf2S/I1jaFNMtjV/0C2trhNuzc0UYVawrZKlbkpv5YxHoK54r84H
X-Gm-Gg: AZFdTZd99qRmP6PS8V58f5bGvM6aiT9OXwv3dFaZTw+O7cvN+vs//Hvu4n3Obz/mJM7
 tEq0hDe0qm/vS1qBoNtx9JSrk1/BpvObGGTwdB1xiu8KUQbXfMws9TCVG5eK72vorfWrR7lgxuf
 hdlFS8R0HFSpkoy6xuwJ7K1IpqV7SceulkCPb6iQNqFgnHjT+O5odpY6EADi+4yMJGU8cXQNj/6
 wWhpxyWmQjifvOchr/aP66ayWOWGD9cEalazkZGT3BKDnqPPb6HJCKBzqjbQwR36keHaV43M4Mm
 QCK1L64IihL2QAODTHqZxbz02fPIR1Aprqc51eN372dNR0Q+JLHgN3Uru73tdMxBiZ8kQlIV2J6
 3tw/5ioRlbAuW1ffKk4jD/TtMD5a6l1FnTdGDYZpf6U3e4X0N0dbZqN3t9jG8Ej0tolXmNHjWoT
 lcl14SYopuEko2euOAlYX1L/ayScwXo+Twv7jWZP69WyOP7oaD/hvuoMbgbnlpr/VE8HNeeEQzt
 MsDB+BAaV4x4ZZN7G3TXIakvVfdurAXp6REmBq3Wu5+g4XT0jtUeEuIU5jLGi88zdSvnXi6OSFk
 PNWjbFhlHIlbvnxkhbEpEzb9G0EKQwCw7epzU1e58sQ5ezqKoSGmNd7Z7pCkK8p6VtO0snWXi7k
 5DskPCjab9Q==
X-Received: by 2002:a05:6870:e311:b0:4bf:1877:9efc with SMTP id
 586e51a60fabf-4f514c70718mr3028320fac.41.1796850491125; 
 Wed, 09 Dec 2026 13:08:11 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f4c1038851sm2753550fac.12.2026.12.09.13.08.09
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 09 Dec 2026 13:08:10 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 tipreaditya@gmail.com
Subject: Re: [PATCH v2] drm/vkms: Keep composition enabled for concurrent users
Date: Wed,  9 Dec 2026 16:07:38 -0500
Message-ID: <20261209210738.57957-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261129210542.53757-1-tipreaditya@gmail.com>
References: <20261129210542.53757-1-tipreaditya@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Just following up on v2. Are there any remaining concerns with the
composer reference-counting approach?

The IGT CRC/writeback regression test passes with this patch applied.

Thanks,
Aditya
