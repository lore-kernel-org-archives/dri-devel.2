Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A987E606A327
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6XxUsyZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 461B2112860;
	Thu, 10 Dec 2026 09:35:44 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F12561125C1
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:21:33 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso1361625f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 11:21:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796844092; cv=none;
 d=google.com; s=arc-20260327;
 b=gkTzftQY//Z8xTYpLXsTcFzpUx8r7KkjlFvBj8OWEp6oW0uWuPXuIojm+mueeCz2nL
 EDjmrb9glJ1TdQ1b1g3dp0fXPloBAAV4C60yi+HXnjcHHUq4lYk4IInrBMD+rhWebCpR
 WEh/TwYbrM4c2OSbqDHCo5/796G5r8CNda2lcvb2l9oEoNFHPsOX1+VT7secjspkDx1T
 dToEqGBDAb+drYrbc3btrH1lJKoj7X27f+su37DN99zxWKhavyHV2y5RmXZAbbs7ZtiU
 Tp2tKwbJgy6uBxFCbr6Ei+60AM5LqMwnBAYl3yVZeFEoK15N0G49Hk66WrnP6AFUBLL7
 nwqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=UYfjyJ8oHE4mCbDmG8lhHLcZyeibwUs5oaY10j+zhRk=;
 fh=jLuUL04qqUkVUPixp0/an3tBbfjxPcdUjwsfu6DQBLc=;
 b=NBFyGMVsRHHEX2ONBr/15m1dA/zzxYVoVX7OQSsYUXS6tSPi+KwTY1PO/yVZeM5P/n
 VXQE4OQKQozM61dxfvNnR4+QzByh1B/3ySJUGAwz66LBR8RqUwRaExAig9eNMG2HagCP
 hXoout4rKbpeH97UVpSX7cPaUsKpauldSLvs4GSkx1LDXUqWB6woE8x+9yDEpS7jXLMp
 Li1gsDsiX/d4D6Y1hGJaWMHlxC1HJZI7zDW5b4hMQ6TZombR+EaHgWLUmykjKX3zZ2bP
 UVtKkF8R9FUwRe4mfc3yviFSwsqhETMEOd8AspJ+C4jTTPAjEe62Zwcmg7YpswGNbH2u
 oTvg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796844092; x=1797448892; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UYfjyJ8oHE4mCbDmG8lhHLcZyeibwUs5oaY10j+zhRk=;
 b=u6XxUsyZjnJO4iEpyRsWMWp+VLsXpgO2qoablumROo4jmgQ05pzwsR8UTumjV/YsI7
 u8eli3x1WgVaQWonUdNxXb9B5e5DUxP3QCEgSIuYZSUp8lv6ioDwvzU+nILmhyDPuq8j
 cu+gXSIU3KBskpEketo6mK7CvS01Aj/Y0hBT1stjmthwCG/j2c1rXHaD/eZ8KedoAnt/
 +BG4jjCdWuUArC98SRfJen7UhFu9Xce7aD9LfwO6TX0UQcDTqaBd2dcz8FsQvyYEuq6C
 IUZ5TvpD2Wk0+EuxrORsAD1K1Nq3F0+YSjyYwsIGQSgFZ5um7Jja7b1Pe1TEoxoWQLwu
 f+Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844092; x=1797448892;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UYfjyJ8oHE4mCbDmG8lhHLcZyeibwUs5oaY10j+zhRk=;
 b=KsvjhW7O+GRzKGUPQ2MECP+X7jAw7juY3KLgGfRYDv7UEh9GvpwTHg+XeY0T/YYdW3
 Jsm3pM/Gt16Fplxn40zdBN5Y2oyJvm25IDq50SFYga85WW9LSm2lpyCbP0+1e8rn6Oik
 uNIrrKmRVcUmgni9wJuXp7IFBY1NJMhfJqs01525knB/ydqMoa2QgQcpQ4nRhSDU8mv5
 cIFEc0gt8UszSybnQ1Nkm5AfoFE7uCa8qr1PKSXn+3hElZQo3UPJ85slLIu8jfVs7sQr
 o5e7GXidm+IXT/8Ut3WExGypJ1i2y5uz092Byb0fW3OSgpTAAxXptcjq9QBxVktBKvt7
 FKYA==
X-Forwarded-Encrypted: i=1;
 AL+hErFmKB8Ki7eMfLV/7pEZVsgfUzNonS6Xwo4zvFRhAe5YgYn1bvMsfDpRf1REiWtiBjzPcVC3gwcVazQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG14mAPQeY7/XmXI6Gvfk+ArAIDesu1PmWi4HFpjQBVQlp65mba
 x6NRuAYwSagRGjiOhTtTIZJBxPsK4jMgQGiYebLv0WPdwRtB6IBPyl6wqQKkeKmwy+xh6vjSFP9
 yedNe1eU8XEXe0Jfr0/AFf5sNNcQVvZ0=
X-Gm-Gg: AZFdTZcS6KwH++Mm7CHpRDERwqMWCvpMwOwA3xmDzgoCh9gklBNcaU/zhtAh4xOHPsW
 XD9Ft7CRXTo/UpuhDK/b7j0FsKBNbAP20iNZOFqTuDYWkvlYsgDbbV00NS2GJGKm3BI1BB9uFi6
 mn6/IeUH4jUPVIA/4Lk6+ErFeFmbw8YWYvv4YEeYczb3hEnyeTbk0zGodhwbpCc9fI/3Tha/ytb
 7upK73ZS2pSsXjAgynajF/sitfMa/U2YblRcMxGDbpnVWBfMm85qlSkbK/BM/4qDab3lz1CP1Zb
 4N8fBoT5zjtR1ZHmZVvky3+Xb7MBmdZ6JkbVmd/zsATxvzYCIDwwqq1yRsdpLGmv3VQilsbR3+/
 4V10cSV+FWG7BAqa3hUeQlOGjpmem61x3MLR/tqO1c9Us/jikbGVpGll46mNrFe7I7TIjGMirbb
 H0xIlVtEvOFu5Q92I=
X-Received: by 2002:adf:e18a:0:b0:4ac:f59:60de with SMTP id
 ffacd0b85a97d-4e047fece0emr6716541f8f.18.1796844091868; Wed, 09 Dec 2026
 11:21:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com>
 <f1fa2592-c531-9708-c7fe-b48822fc9843@amd.com>
In-Reply-To: <f1fa2592-c531-9708-c7fe-b48822fc9843@amd.com>
From: Wong Steve <shyckless@gmail.com>
Date: Thu, 10 Dec 2026 03:21:18 +0800
X-Gm-Features: Aa3M54rHr9Sw78ou75N-OX4LlDYZGYjeTBTkXL6OE632aMgNX1xarHBhyXFqOQk
Message-ID: <CA+X8SdhmpTUz+YgRwhpRMp=ahd4T9wv3CLLd6S6yKxwLYzW6Eg@mail.gmail.com>
Subject: Re: [PATCH RFC 0/2] accel/amdxdna: Limit cross-process queries to
 CAP_PERFMON
To: Lizhi Hou <lizhi.hou@amd.com>
Cc: ogabbay@kernel.org, mamin506@gmail.com, superm1@kernel.org, 
 linux-kernel@vger.kernel.org, max.zhen@amd.com, 
 dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 10 Dec 2026 09:35:43 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, that's good to hear. I'll drop this series then.

Suyuan

Lizhi Hou <lizhi.hou@amd.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8810=E6=97=A5=
=E5=91=A8=E5=9B=9B 03:07=E5=86=99=E9=81=93=EF=BC=9A
>
>
> On 12/8/26 22:36, Suyuan Wang via B4 Relay wrote:
> > The hardware context queries and the BO usage query of amdxdna return
> > data about every process that uses the NPU to any user who can open the
> > accel node: PIDs, command counters, PASIDs, heap and BO memory use, QoS
> > settings and firmware error state with program counters.
> >
> > These patches limit the data about other processes to callers with
> > CAP_PERFMON or CAP_SYS_ADMIN. Other callers only get the data of their
> > own process. The caller's process is compared through drm_file->pid
> > rather than client->pid, which is fixed at open time and can be wrong
> > for inherited or passed file descriptors and after PID reuse.
>
> Thanks a lot for providing the patches. We already fixed this in out
> tree driver.
>
> https://github.com/amd/xdna-driver/blob/main/drivers/accel/amdxdna/amdxdn=
a_drv.h#L350
>
> We are working on upstream it.
>
>
> Lizhi
>
> >
> > I'm sending this as an RFC because it changes what existing tools see.
> > The XRT SHIM uses these queries for its hardware context and memory
> > usage reports. Unprivileged monitoring processes will no longer see
> > contexts owned by other processes, including those of the same user,
> > and a report may then say that no hardware contexts are running while
> > other processes use the NPU. Privileged queries keep the full device
> > view. If you would rather allow the same user, or keep the queries open
> > and limit only some of the fields, I can change that.
> >
> > Found by code inspection. Compile tested on x86_64 (W=3D1 and sparse, n=
o
> > new warnings); I don't have a Ryzen AI NPU, so this is not tested on
> > hardware.
> >
> > ---
> > Suyuan Wang (2):
> >        accel/amdxdna: Only show other processes' hardware contexts with=
 CAP_PERFMON
> >        accel/amdxdna: Don't report another process's BO usage without C=
AP_PERFMON
> >
> >   drivers/accel/amdxdna/aie2_pci.c        | 11 +++++++++++
> >   drivers/accel/amdxdna/amdxdna_gem.c     |  9 ++++++++-
> >   drivers/accel/amdxdna/amdxdna_pci_drv.c |  4 +++-
> >   drivers/accel/amdxdna/amdxdna_pci_drv.h | 14 ++++++++++++++
> >   include/uapi/drm/amdxdna_accel.h        |  8 ++++++--
> >   5 files changed, 42 insertions(+), 4 deletions(-)
> >
> >
